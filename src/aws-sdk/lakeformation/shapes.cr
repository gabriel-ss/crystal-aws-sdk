require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LakeFormation
  # A permission that contributed to a principal's access.
  class AccessContribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principal that the permission was granted to.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The resource that the permission was granted on.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # The permissions that contributed to the principal's access.
    member actions : ::Array((AWS::LakeFormation::Permission | ::String)), "Actions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # How the permission applies to the principal, for example `Explicitly
    # Granted` or `Data Lake Administrator`.
    member issuing_source : ::String, "IssuingSource"

    # The condition of the permission.
    member condition : AWS::LakeFormation::Condition, "Condition"

    define_shape_methods
  end

  # A principal's effective access on a resource.
  class AccessDecision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principal.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The actions the principal is authorized to perform on the resource.
    member authorized_actions : ::Array((AWS::LakeFormation::Permission | ::String)), "AuthorizedActions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # Details about the principal's `SELECT` access on the table.
    member select_action_details : AWS::LakeFormation::SelectActionDetails, "SelectActionDetails"

    # The permissions that contributed to the principal's access.
    member contributing_grants : ::Array(AWS::LakeFormation::AccessContribution), "ContributingGrants"

    # The row-level security policies that filter the principal's rows.
    member contributing_rls_policies : ::Array(AWS::LakeFormation::RLSContribution), "ContributingRLSPolicies"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to a resource was denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AddLFTagsToResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database, table, or column resource to which to attach an LF-tag.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # **Required.**
    # The LF-tags to attach to the resource.
    member lf_tags : ::Array(AWS::LakeFormation::LFTagPair), "LFTags", required: true

    define_shape_methods
  end

  class AddLFTagsToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of failures to tag the resource.
    member failures : ::Array(AWS::LakeFormation::LFTagError), "Failures"

    define_shape_methods
  end

  # A new object to add to the governed table.
  class AddObjectInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location of the object.
    member uri : ::String, "Uri", required: true

    # **Required.**
    # The Amazon S3 ETag of the object. Returned by `GetTableObjects` for
    # validation and used to identify changes to the underlying data.
    member e_tag : ::String, "ETag", required: true

    # **Required.**
    # The size of the Amazon S3 object in bytes.
    member size : ::Int64, "Size", default: 0_i64, required: true

    # A list of partition values for the object. A value must be specified
    # for each partition key associated with the table.
    #
    # The supported data types are integer, long, date(yyyy-MM-dd),
    # timestamp(yyyy-MM-dd HH:mm:ssXXX or yyyy-MM-dd HH:mm:ss"), string and
    # decimal.
    member partition_values : ::Array(::String), "PartitionValues"

    define_shape_methods
  end

  # A structure that you pass to indicate you want all rows in a filter.
  class AllRowsWildcard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource to be created or added already exists.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  class AnalyzeAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The principal whose access to analyze.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal", required: true

    # For an IAM Identity Center principal, the Amazon Resource Name (ARN)
    # of the Identity and Access Management (IAM) role that its session
    # uses. Only one role is supported.
    member groups : ::Array(::String), "Groups"

    # Attributes that override the principal's attributes for the analysis.
    # You can specify up to 50 attributes. If you don't specify any, the
    # analysis uses the principal's existing attributes.
    member context_attributes : ::Array(AWS::LakeFormation::ContextAttribute), "ContextAttributes"

    # **Required.**
    # The resource on which to analyze access.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    define_shape_methods
  end

  class AnalyzeAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principal's access on the resource.
    member access_decision : AWS::LakeFormation::AccessDecision, "AccessDecision"

    define_shape_methods
  end

  # Represents all resources of the specified type in a Data Catalog,
  # including resources that are created after the grant.
  class AnyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource that the grant covers. The only supported value
    # is `TABLE`.
    member resource_type : (AWS::LakeFormation::AnyResourceSupportedTypes | ::String), "ResourceType", converter: AWS::LakeFormation::Converters::AnyResourceSupportedTypes, required: true

    # The ID of the Data Catalog. By default, it's your account ID.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::AnyResourceSupportedTypes, AnyResourceSupportedTypes,
    {Table, "TABLE", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ApplicationStatus, ApplicationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class AssumeDecoratedRoleWithSAMLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A SAML assertion consisting of an assertion statement for the user who
    # needs temporary credentials. This must match the SAML assertion that
    # was issued to IAM. This must be Base64 encoded.
    member saml_assertion : ::String, "SAMLAssertion", required: true

    # **Required.**
    # The role that represents an IAM principal whose scope down policy
    # allows it to call credential vending APIs such as
    # `GetTemporaryTableCredentials`. The caller must also have iam:PassRole
    # permission on this role.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the SAML provider in IAM that
    # describes the IdP.
    member principal_arn : ::String, "PrincipalArn", required: true

    # The time period, between 900 and 43,200 seconds, for the timeout of
    # the temporary credentials.
    member duration_seconds : ::Int32, "DurationSeconds"

    define_shape_methods
  end

  class AssumeDecoratedRoleWithSAMLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID for the temporary credentials. (The access key
    # consists of an access key ID and a secret key).
    member access_key_id : ::String, "AccessKeyId"

    # The secret key for the temporary credentials. (The access key consists
    # of an access key ID and a secret key).
    member secret_access_key : ::String, "SecretAccessKey"

    # The session token for the temporary credentials.
    member session_token : ::String, "SessionToken"

    # The date and time when the temporary credentials expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class AttachRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy to attach.
    member name : ::String, "Name", required: true

    # **Required.**
    # The resource to which the row-level security policy is attached.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # The principal to which the row-level security policy applies.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # A Lake Formation condition, which applies to the row-level security
    # policy attachment and contains an expression.
    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates whether this policy becomes the default row-level security
    # policy for the resource. The default policy applies to all principals
    # by default.
    member set_default : ::Bool, "SetDefault"

    define_shape_methods
  end

  class AttachRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure used to include auditing information on the privileged API.
  class AuditContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter engine can populate the 'AdditionalAuditContext'
    # information with the request ID for you to track. This information
    # will be displayed in CloudTrail log in your account.
    member additional_audit_context : ::String, "AdditionalAuditContext"

    define_shape_methods
  end

  class BatchGrantPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A list of up to 20 entries for resource permissions to be granted by
    # batch operation to the principal.
    member entries : ::Array(AWS::LakeFormation::BatchPermissionsRequestEntry), "Entries", required: true

    define_shape_methods
  end

  class BatchGrantPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of failures to grant permissions to the resources.
    member failures : ::Array(AWS::LakeFormation::BatchPermissionsFailureEntry), "Failures"

    define_shape_methods
  end

  # A list of failures when performing a batch grant or batch revoke
  # operation.
  class BatchPermissionsFailureEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identifier for an entry of the batch request.
    member request_entry : AWS::LakeFormation::BatchPermissionsRequestEntry, "RequestEntry"

    # An error message that applies to the failure of the entry.
    member error : AWS::LakeFormation::ErrorDetail, "Error"

    define_shape_methods
  end

  # A permission to a resource granted by batch operation to the principal.
  class BatchPermissionsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the batch permissions request entry.
    member id : ::String, "Id", required: true

    # The principal to be granted a permission.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The resource to which the principal is to be granted a permission.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # The permissions to be granted.
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates if the option to pass permissions is granted.
    member permissions_with_grant_option : ::Array((AWS::LakeFormation::Permission | ::String)), "PermissionsWithGrantOption", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    define_shape_methods
  end

  class BatchRevokePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A list of up to 20 entries for resource permissions to be revoked by
    # batch operation to the principal.
    member entries : ::Array(AWS::LakeFormation::BatchPermissionsRequestEntry), "Entries", required: true

    define_shape_methods
  end

  class BatchRevokePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of failures to revoke permissions to the resources.
    member failures : ::Array(AWS::LakeFormation::BatchPermissionsFailureEntry), "Failures"

    define_shape_methods
  end

  class CancelTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The transaction to cancel.
    member transaction_id : ::String, "TransactionId", required: true

    define_shape_methods
  end

  class CancelTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure for the catalog object.
  class CatalogResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An identifier for the catalog resource.
    member id : ::String, "Id"

    define_shape_methods
  end

  # A row filter that applies to a column.
  class CellFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the column.
    member column_name : ::String, "ColumnName"

    # The filter expression for the column.
    member row_filter_expression : ::String, "RowFilterExpression"

    define_shape_methods
  end

  # A column in a table that a row-level security policy's filter expression
  # can reference.
  class Column
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the column.
    member name : ::String, "Name", required: true

    # The data type of the column.
    member type_ : ::String, "Type"

    define_shape_methods
  end

  # A structure containing the name of a column resource and the LF-tags
  # attached to it.
  class ColumnLFTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a column resource.
    member name : ::String, "Name"

    # The LF-tags attached to a column resource.
    member lf_tags : ::Array(AWS::LakeFormation::LFTagPair), "LFTags"

    define_shape_methods
  end

  # A wildcard object, consisting of an optional list of excluded column
  # names or indexes.
  class ColumnWildcard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Excludes column names. Any column with this name will be excluded.
    member excluded_column_names : ::Array(::String), "ExcludedColumnNames"

    define_shape_methods
  end

  class CommitTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The transaction to commit.
    member transaction_id : ::String, "TransactionId", required: true

    define_shape_methods
  end

  class CommitTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the transaction.
    member transaction_status : (AWS::LakeFormation::TransactionStatus | ::String), "TransactionStatus", converter: AWS::LakeFormation::Converters::TransactionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ComparisonOperator, ComparisonOperator,
    {Eq, "EQ", ""},
    {Ne, "NE", ""},
    {Le, "LE", ""},
    {Lt, "LT", ""},
    {Ge, "GE", ""},
    {Gt, "GT", ""},
    {Contains, "CONTAINS", ""},
    {NotContains, "NOT_CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {In, "IN", ""},
    {Between, "BETWEEN", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Two processes are trying to modify a resource simultaneously.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  # A Lake Formation condition, which applies to permissions and opt-ins
  # that contain an expression.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An expression written based on the Cedar Policy Language used to match
    # the principal attributes.
    member expression : ::String, "Expression"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Multiple resources exist with the same Amazon S3 location
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # An attribute used to analyze a principal's access.
  class ContextAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the attribute.
    member key : ::String, "Key"

    # The value of the attribute.
    member value : ::String, "Value"

    # The source of the attribute: `IAM` for IAM principal tags or `IDP` for
    # identity provider claims.
    member provider_type : (AWS::LakeFormation::ContextAttributeProviderType | ::String), "ProviderType", converter: AWS::LakeFormation::Converters::ContextAttributeProviderType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ContextAttributeProviderType, ContextAttributeProviderType,
    {Iam, "IAM", ""},
    {Idp, "IDP", ""},
  )

  class CreateDataCellsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `DataCellsFilter` structure containing information about the data
    # cells filter.
    member table_data : AWS::LakeFormation::DataCellsFilter, "TableData", required: true

    define_shape_methods
  end

  class CreateDataCellsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateLFTagExpressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the expression.
    member name : ::String, "Name", required: true

    # A description with information about the LF-Tag expression.
    member description : ::String, "Description"

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A list of LF-Tag conditions (key-value pairs).
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression", required: true

    define_shape_methods
  end

  class CreateLFTagExpressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateLFTagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # A list of possible values an attribute can take.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  class CreateLFTagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateLakeFormationIdentityCenterConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, view definitions, and other control
    # information to manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # The ARN of the IAM Identity Center instance for which the operation
    # will be executed. For more information about ARNs, see Amazon Resource
    # Names (ARNs) and Amazon Web Services Service Namespaces in the Amazon
    # Web Services General Reference.
    member instance_arn : ::String, "InstanceArn"

    # A list of the account IDs of Amazon Web Services accounts of
    # third-party applications that are allowed to access data managed by
    # Lake Formation.
    member external_filtering : AWS::LakeFormation::ExternalFilteringConfiguration, "ExternalFiltering"

    # A list of Amazon Web Services account IDs and/or Amazon Web Services
    # organization/organizational unit ARNs that are allowed to access data
    # managed by Lake Formation.
    #
    # If the `ShareRecipients` list includes valid values, a resource share
    # is created with the principals you want to have access to the
    # resources.
    #
    # If the `ShareRecipients` value is null or the list is empty, no
    # resource share is created.
    member share_recipients : ::Array(AWS::LakeFormation::DataLakePrincipal), "ShareRecipients"

    # A list of service integrations for enabling trusted identity
    # propagation with external services such as Redshift.
    member service_integrations : ::Array(AWS::LakeFormation::ServiceIntegrationUnion::Type), "ServiceIntegrations", converter: AWS::LakeFormation::ServiceIntegrationUnion::JSONArrayConverter

    define_shape_methods
  end

  class CreateLakeFormationIdentityCenterConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Lake Formation application
    # integrated with IAM Identity Center.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  class CreateLakeFormationOptInRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal", required: true

    # **Required.**
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    member condition : AWS::LakeFormation::Condition, "Condition"

    define_shape_methods
  end

  class CreateLakeFormationOptInResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the row-level security policy within the Data
    # Catalog.
    member name : ::String, "Name", required: true

    # **Required.**
    # The list of columns that the filter expression references. These
    # columns define the shape of the data that the policy can be attached
    # to.
    member attachment_columns : ::Array(AWS::LakeFormation::Column), "AttachmentColumns", required: true

    # **Required.**
    # A filter predicate, written in a SQL-like syntax, that Lake Formation
    # evaluates against each row. Only the rows for which the expression
    # evaluates to true are returned to the principal.
    member filter_expression : ::String, "FilterExpression", required: true

    define_shape_methods
  end

  class CreateRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::CredentialsScope, CredentialsScope,
    {Read, "READ", ""},
    {Readwrite, "READWRITE", ""},
  )

  # A structure that describes certain columns on certain rows.
  class DataCellsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the catalog to which the table belongs.
    member table_catalog_id : ::String, "TableCatalogId", required: true

    # **Required.**
    # A database in the Glue Data Catalog.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # A table in the database.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # The name given by the user to the data filter cell.
    member name : ::String, "Name", required: true

    # A PartiQL predicate.
    member row_filter : AWS::LakeFormation::RowFilter, "RowFilter"

    # A list of column names and/or nested column attributes. When
    # specifying nested attributes, use a qualified dot (.) delimited format
    # such as "address"."zip". Nested attributes within this list may not
    # exceed a depth of 5.
    member column_names : ::Array(::String), "ColumnNames"

    # A wildcard with exclusions.
    #
    # You must specify either a `ColumnNames` list or the `ColumnWildCard`.
    member column_wildcard : AWS::LakeFormation::ColumnWildcard, "ColumnWildcard"

    # The ID of the data cells filter version.
    member version_id : ::String, "VersionId"

    define_shape_methods
  end

  # A structure for a data cells filter resource.
  class DataCellsFilterResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the catalog to which the table belongs.
    member table_catalog_id : ::String, "TableCatalogId"

    # A database in the Glue Data Catalog.
    member database_name : ::String, "DatabaseName"

    # The name of the table.
    member table_name : ::String, "TableName"

    # The name of the data cells filter.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The Lake Formation principal. Supported principals are IAM users or IAM
  # roles.
  class DataLakePrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An identifier for the Lake Formation principal.
    member data_lake_principal_identifier : ::String, "DataLakePrincipalIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::DataLakeResourceType, DataLakeResourceType,
    {AnyResource, "ANY_RESOURCE", ""},
    {Catalog, "CATALOG", ""},
    {Database, "DATABASE", ""},
    {Table, "TABLE", ""},
    {DataLocation, "DATA_LOCATION", ""},
    {LfTag, "LF_TAG", ""},
    {LfTagPolicy, "LF_TAG_POLICY", ""},
    {LfTagPolicyDatabase, "LF_TAG_POLICY_DATABASE", ""},
    {LfTagPolicyTable, "LF_TAG_POLICY_TABLE", ""},
    {LfNamedTagExpression, "LF_NAMED_TAG_EXPRESSION", ""},
    {UserDefinedFunction, "USER_DEFINED_FUNCTION", ""},
  )

  # A structure representing a list of Lake Formation principals designated
  # as data lake administrators and lists of principal permission entries
  # for default create database and default create table permissions.
  class DataLakeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Lake Formation principals. Supported principals are IAM
    # users or IAM roles.
    member data_lake_admins : ::Array(AWS::LakeFormation::DataLakePrincipal), "DataLakeAdmins"

    # A list of Lake Formation principals with only view access to the
    # resources, without the ability to make changes. Supported principals
    # are IAM users or IAM roles.
    member read_only_admins : ::Array(AWS::LakeFormation::DataLakePrincipal), "ReadOnlyAdmins"

    # Specifies whether access control on newly created database is managed
    # by Lake Formation permissions or exclusively by IAM permissions.
    #
    # A null value indicates access control by Lake Formation permissions. A
    # value that assigns ALL to IAM_ALLOWED_PRINCIPALS indicates access
    # control by IAM permissions. This is referred to as the setting "Use
    # only IAM access control," and is for backward compatibility with the
    # Glue permission model implemented by IAM permissions.
    #
    # The only permitted values are an empty array or an array that contains
    # a single JSON object that grants ALL to IAM_ALLOWED_PRINCIPALS.
    #
    # For more information, see [Changing the Default Security Settings for
    # Your Data
    # Lake](https://docs.aws.amazon.com/lake-formation/latest/dg/change-settings.html).
    member create_database_default_permissions : ::Array(AWS::LakeFormation::PrincipalPermissions), "CreateDatabaseDefaultPermissions"

    # Specifies whether access control on newly created table is managed by
    # Lake Formation permissions or exclusively by IAM permissions.
    #
    # A null value indicates access control by Lake Formation permissions. A
    # value that assigns ALL to IAM_ALLOWED_PRINCIPALS indicates access
    # control by IAM permissions. This is referred to as the setting "Use
    # only IAM access control," and is for backward compatibility with the
    # Glue permission model implemented by IAM permissions.
    #
    # The only permitted values are an empty array or an array that contains
    # a single JSON object that grants ALL to IAM_ALLOWED_PRINCIPALS.
    #
    # For more information, see [Changing the Default Security Settings for
    # Your Data
    # Lake](https://docs.aws.amazon.com/lake-formation/latest/dg/change-settings.html).
    member create_table_default_permissions : ::Array(AWS::LakeFormation::PrincipalPermissions), "CreateTableDefaultPermissions"

    # A key-value map that provides an additional configuration on your data
    # lake. The following key-value pairs are supported:
    #
    # - `CROSS_ACCOUNT_VERSION` - Accepted values are 1, 2, 3, 4, and 5.
    # - `SET_SOURCE_IDENTITY` - Accepted values are `TRUE` and `FALSE`. When
    #   set to `TRUE`, Lake Formation includes the IAM role identifier that
    #   was used to query in the S3 data event CloudTrail logs for
    #   `s3:GetObject` calls. For more information, see [Tracking query
    #   engine IAM roles in S3 data
    #   events](https://docs.aws.amazon.com/lake-formation/latest/dg/cloudtrail-logging.html#source-identity-cloudtrail).
    member parameters : ::Hash(::String, ::String), "Parameters"

    # A list of the resource-owning account IDs that the caller's account
    # can use to share their user access details (user ARNs). The user ARNs
    # can be logged in the resource owner's CloudTrail log.
    #
    # You may want to specify this property when you are in a high-trust
    # boundary, such as the same team or company.
    member trusted_resource_owners : ::Array(::String), "TrustedResourceOwners"

    # Whether to allow Amazon EMR clusters to access data managed by Lake
    # Formation.
    #
    # If true, you allow Amazon EMR clusters to access data in Amazon S3
    # locations that are registered with Lake Formation.
    #
    # If false or null, no Amazon EMR clusters will be able to access data
    # in Amazon S3 locations that are registered with Lake Formation.
    #
    # For more information, see [(Optional) Allow external data
    # filtering](https://docs.aws.amazon.com/lake-formation/latest/dg/initial-LF-setup.html#external-data-filter).
    member allow_external_data_filtering : ::Bool, "AllowExternalDataFiltering"

    # Whether to allow a third-party query engine to get data access
    # credentials without session tags when a caller has full data access
    # permissions.
    member allow_full_table_external_data_access : ::Bool, "AllowFullTableExternalDataAccess"

    # A list of the account IDs of Amazon Web Services accounts with Amazon
    # EMR clusters that are to perform data filtering.>
    member external_data_filtering_allow_list : ::Array(AWS::LakeFormation::DataLakePrincipal), "ExternalDataFilteringAllowList"

    # Lake Formation relies on a privileged process secured by Amazon EMR or
    # the third party integrator to tag the user's role while assuming it.
    # Lake Formation will publish the acceptable key-value pair, for example
    # key = "LakeFormationTrustedCaller" and value = "TRUE" and the third
    # party integrator must properly tag the temporary security credentials
    # that will be used to call Lake Formation's administrative APIs.
    member authorized_session_tag_value_list : ::Array(::String), "AuthorizedSessionTagValueList"

    # Use these settings to control access for a session with a propagated
    # identity from an external identity provider (IdP).
    #
    # If you omit `IdpSettings` from a `PutDataLakeSettings` request, Lake
    # Formation preserves your stored IdP settings.
    member idp_settings : AWS::LakeFormation::IdpSettings, "IdpSettings"

    define_shape_methods
  end

  # A structure for a data location object where permissions are granted or
  # revoked.
  class DataLocationResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the data
    # location resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # The identifier for the Data Catalog where the location is registered
    # with Lake Formation. By default, it is the account ID of the caller.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  # A structure for the database object.
  class DatabaseResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the database resource. Unique to the Data Catalog.
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog. By default, it is the account ID
    # of the caller.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class DeleteDataCellsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the catalog to which the table belongs.
    member table_catalog_id : ::String, "TableCatalogId"

    # A database in the Glue Data Catalog.
    member database_name : ::String, "DatabaseName"

    # A table in the database.
    member table_name : ::String, "TableName"

    # The name given by the user to the data filter cell.
    member name : ::String, "Name"

    define_shape_methods
  end

  class DeleteDataCellsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLFTagExpressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the LF-Tag expression.
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog. By default, the account ID in
    # which the LF-Tag expression is saved.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class DeleteLFTagExpressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLFTagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The key-name for the LF-tag to delete.
    member tag_key : ::String, "TagKey", required: true

    define_shape_methods
  end

  class DeleteLFTagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLakeFormationIdentityCenterConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, view definition, and other control
    # information to manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class DeleteLakeFormationIdentityCenterConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLakeFormationOptInRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal", required: true

    # **Required.**
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    member condition : AWS::LakeFormation::Condition, "Condition"

    define_shape_methods
  end

  class DeleteLakeFormationOptInResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object to delete from the governed table.
  class DeleteObjectInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location of the object to delete.
    member uri : ::String, "Uri", required: true

    # The Amazon S3 ETag of the object. Returned by `GetTableObjects` for
    # validation and used to identify changes to the underlying data.
    member e_tag : ::String, "ETag"

    # A list of partition values for the object. A value must be specified
    # for each partition key associated with the governed table.
    member partition_values : ::Array(::String), "PartitionValues"

    define_shape_methods
  end

  class DeleteObjectsOnCancelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Glue data catalog that contains the governed table. Defaults to
    # the current account ID.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database that contains the governed table.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the governed table.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # ID of the transaction that the writes occur in.
    member transaction_id : ::String, "TransactionId", required: true

    # **Required.**
    # A list of VirtualObject structures, which indicates the Amazon S3
    # objects to be deleted if the transaction cancels.
    member objects : ::Array(AWS::LakeFormation::VirtualObject), "Objects", required: true

    define_shape_methods
  end

  class DeleteObjectsOnCancelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # deregister.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeregisterResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeLakeFormationIdentityCenterConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class DescribeLakeFormationIdentityCenterConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # The Amazon Resource Name (ARN) of the connection.
    member instance_arn : ::String, "InstanceArn"

    # The Amazon Resource Name (ARN) of the Lake Formation application
    # integrated with IAM Identity Center.
    member application_arn : ::String, "ApplicationArn"

    # Indicates if external filtering is enabled.
    member external_filtering : AWS::LakeFormation::ExternalFilteringConfiguration, "ExternalFiltering"

    # A list of Amazon Web Services account IDs or Amazon Web Services
    # organization/organizational unit ARNs that are allowed to access data
    # managed by Lake Formation.
    #
    # If the `ShareRecipients` list includes valid values, a resource share
    # is created with the principals you want to have access to the
    # resources as the `ShareRecipients`.
    #
    # If the `ShareRecipients` value is null or the list is empty, no
    # resource share is created.
    member share_recipients : ::Array(AWS::LakeFormation::DataLakePrincipal), "ShareRecipients"

    # A list of service integrations for enabling trusted identity
    # propagation with external services such as Redshift.
    member service_integrations : ::Array(AWS::LakeFormation::ServiceIntegrationUnion::Type), "ServiceIntegrations", converter: AWS::LakeFormation::ServiceIntegrationUnion::JSONArrayConverter

    # The Amazon Resource Name (ARN) of the RAM share.
    member resource_share : ::String, "ResourceShare"

    define_shape_methods
  end

  class DescribeResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DescribeResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing information about an Lake Formation resource.
    member resource_info : AWS::LakeFormation::ResourceInfo, "ResourceInfo"

    define_shape_methods
  end

  class DescribeTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The transaction for which to return status.
    member transaction_id : ::String, "TransactionId", required: true

    define_shape_methods
  end

  class DescribeTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `TransactionDescription` object containing information about
    # the transaction.
    member transaction_description : AWS::LakeFormation::TransactionDescription, "TransactionDescription"

    define_shape_methods
  end

  class DetachRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy to detach.
    member name : ::String, "Name", required: true

    # **Required.**
    # The resource from which the row-level security policy is detached.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # The principal for which the row-level security policy is detached.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # A Lake Formation condition, which applies to the row-level security
    # policy attachment and contains an expression.
    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates whether to remove this policy as the default row-level
    # security policy for the resource.
    member remove_default : ::Bool, "RemoveDefault"

    define_shape_methods
  end

  class DetachRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure containing the additional details to be returned in the
  # `AdditionalDetails` attribute of `PrincipalResourcePermissions`.
  #
  # If a catalog resource is shared through Resource Access Manager (RAM),
  # then there will exist a corresponding RAM resource share ARN.
  class DetailsMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A resource share ARN for a catalog resource shared through RAM.
    member resource_share : ::Array(::String), "ResourceShare"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::EnableStatus, EnableStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct EntityNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A specified entity does not exist.
  class EntityNotFoundException < ServiceError
    json_error EntityNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details about an error.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code associated with this error.
    member error_code : ::String, "ErrorCode"

    # A message describing the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Statistics related to the processing of a query statement.
  class ExecutionStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The average time the request took to be executed.
    member average_execution_time_millis : ::Int64, "AverageExecutionTimeMillis", default: 0_i64

    # The amount of data that was scanned in bytes.
    member data_scanned_bytes : ::Int64, "DataScannedBytes", default: 0_i64

    # The number of work units executed.
    member work_units_executed_count : ::Int64, "WorkUnitsExecutedCount", default: 0_i64

    define_shape_methods
  end

  struct ExpiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error where the query request expired.
  class ExpiredException < ServiceError
    json_error ExpiredExceptionPayload, message: message, message_key: "Message"
  end

  class ExtendTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The transaction to extend.
    member transaction_id : ::String, "TransactionId"

    define_shape_methods
  end

  class ExtendTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration for enabling external data filtering for third-party
  # applications to access data managed by Lake Formation .
  class ExternalFilteringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Allows to enable or disable the third-party applications that are
    # allowed to access data managed by Lake Formation.
    member status : (AWS::LakeFormation::EnableStatus | ::String), "Status", converter: AWS::LakeFormation::Converters::EnableStatus, required: true

    # **Required.**
    # List of third-party application `ARNs` integrated with Lake Formation.
    member authorized_targets : ::Array(::String), "AuthorizedTargets", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::FederationSourceErrorCode, FederationSourceErrorCode,
    {AccessDeniedException, "AccessDeniedException", ""},
    {ThrottlingException, "ThrottlingException", ""},
    {InvalidInputException, "InvalidInputException", ""},
    {InvalidResponseException, "InvalidResponseException", ""},
    {EntityNotFoundException, "EntityNotFoundException", ""},
    {OperationNotSupportedException, "OperationNotSupportedException", ""},
    {InternalServiceException, "InternalServiceException", ""},
  )

  struct FederationSourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that the federation source returned, such as
    # `AccessDeniedException` or `ThrottlingException`.
    member federation_source_error_code : (AWS::LakeFormation::FederationSourceErrorCode | ::String), "FederationSourceErrorCode", converter: AWS::LakeFormation::Converters::FederationSourceErrorCode

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A generic exception encapsulating exceptions from the federation source
  # that are not actionable by query engines.
  class FederationSourceException < ServiceError
    json_error FederationSourceExceptionPayload, message: message, message_key: "Message"
  end

  struct FederationSourceRetryableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message that the federation source returned, which describes
    # why the request failed.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The federation source failed. This failure might be temporary. Retry the
  # request.
  class FederationSourceRetryableException < ServiceError
    json_error FederationSourceRetryableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::FieldNameString, FieldNameString,
    {ResourceArn, "RESOURCE_ARN", ""},
    {RoleArn, "ROLE_ARN", ""},
    {LastModified, "LAST_MODIFIED", ""},
  )

  # This structure describes the filtering of columns in a table based on a
  # filter condition.
  class FilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to filter in the filter condition.
    member field : (AWS::LakeFormation::FieldNameString | ::String), "Field", converter: AWS::LakeFormation::Converters::FieldNameString

    # The comparison operator used in the filter condition.
    member comparison_operator : (AWS::LakeFormation::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::LakeFormation::Converters::ComparisonOperator

    # A string with values used in evaluating the filter condition.
    member string_value_list : ::Array(::String), "StringValueList"

    define_shape_methods
  end

  class GetDataCellsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the catalog to which the table belongs.
    member table_catalog_id : ::String, "TableCatalogId", required: true

    # **Required.**
    # A database in the Glue Data Catalog.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # A table in the database.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # The name given by the user to the data filter cell.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetDataCellsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that describes certain columns on certain rows.
    member data_cells_filter : AWS::LakeFormation::DataCellsFilter, "DataCellsFilter"

    define_shape_methods
  end

  class GetDataLakePrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDataLakePrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier of the invoking principal.
    member identity : ::String, "Identity"

    define_shape_methods
  end

  class GetDataLakeSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class GetDataLakeSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure representing a list of Lake Formation principals
    # designated as data lake administrators.
    member data_lake_settings : AWS::LakeFormation::DataLakeSettings, "DataLakeSettings"

    define_shape_methods
  end

  class GetEffectivePermissionsForPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # get permissions.
    member resource_arn : ::String, "ResourceArn", required: true

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetEffectivePermissionsForPathResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the permissions for the specified table or database resource
    # located at the path in Amazon S3.
    member permissions : ::Array(AWS::LakeFormation::PrincipalResourcePermissions), "Permissions"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetGlueFunctionSessionContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARNs of one or more user-defined functions to include in the
    # session context, each in the format
    # `arn:aws:glue:region:account-id:userDefinedFunction/database-name/function-name`.
    member user_defined_function_arns : ::Array(::String), "UserDefinedFunctionArns", required: true

    # The number of seconds the session context is valid. The default is
    # 86,400 (24 hours).
    member duration_seconds : ::Int32, "DurationSeconds"

    define_shape_methods
  end

  class GetGlueFunctionSessionContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the session context.
    member session_context_id : ::String, "SessionContextId"

    # The date and time when the session context expires.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetLFTagExpressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the LF-Tag expression
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog. By default, the account ID.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  class GetLFTagExpressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for the LF-Tag expression.
    member name : ::String, "Name"

    # The description with information about the LF-Tag expression.
    member description : ::String, "Description"

    # The identifier for the Data Catalog. By default, the account ID in
    # which the LF-Tag expression is saved.
    member catalog_id : ::String, "CatalogId"

    # The body of the LF-Tag expression. It is composed of one or more
    # LF-Tag key-value pairs.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression"

    define_shape_methods
  end

  class GetLFTagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    define_shape_methods
  end

  class GetLFTagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey"

    # A list of possible values an attribute can take.
    member tag_values : ::Array(::String), "TagValues"

    define_shape_methods
  end

  class GetQueryStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the plan query operation.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  # A structure for the output.
  class GetQueryStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of a query previously submitted. The possible states are:
    #
    # - PENDING: the query is pending.
    # - WORKUNITS_AVAILABLE: some work units are ready for retrieval and
    #   execution.
    # - FINISHED: the query planning finished successfully, and all work
    #   units are ready for retrieval and execution.
    # - ERROR: an error occurred with the query, such as an invalid query ID
    #   or a backend error.
    member state : (AWS::LakeFormation::QueryStateString | ::String), "State", converter: AWS::LakeFormation::Converters::QueryStateString, required: true

    # An error message when the operation fails.
    member error : ::String, "Error"

    define_shape_methods
  end

  class GetQueryStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the plan query operation.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  class GetQueryStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An `ExecutionStatistics` structure containing execution statistics.
    member execution_statistics : AWS::LakeFormation::ExecutionStatistics, "ExecutionStatistics"

    # A `PlanningStatistics` structure containing query planning statistics.
    member planning_statistics : AWS::LakeFormation::PlanningStatistics, "PlanningStatistics"

    # The time that the query was submitted.
    member query_submission_time : ::Time, "QuerySubmissionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy to retrieve.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An `RLSPolicy` structure containing the definition of the requested
    # row-level security policy.
    member rls_policy : AWS::LakeFormation::RLSPolicy, "RLSPolicy"

    define_shape_methods
  end

  class GetResourceLFTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database, table, or column resource for which you want to return
    # LF-tags.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # Indicates whether to show the assigned LF-tags.
    member show_assigned_lf_tags : ::Bool, "ShowAssignedLFTags"

    define_shape_methods
  end

  class GetResourceLFTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of LF-tags applied to a database resource.
    member lf_tag_on_database : ::Array(AWS::LakeFormation::LFTagPair), "LFTagOnDatabase"

    # A list of LF-tags applied to a table resource.
    member lf_tags_on_table : ::Array(AWS::LakeFormation::LFTagPair), "LFTagsOnTable"

    # A list of LF-tags applied to a column resource.
    member lf_tags_on_columns : ::Array(AWS::LakeFormation::ColumnLFTag), "LFTagsOnColumns"

    define_shape_methods
  end

  class GetTableObjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The catalog containing the governed table. Defaults to the caller’s
    # account.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database containing the governed table.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The governed table for which to retrieve objects.
    member table_name : ::String, "TableName", required: true

    # The transaction ID at which to read the governed table contents. If
    # this transaction has aborted, an error is returned. If not set,
    # defaults to the most recent committed transaction. Cannot be specified
    # along with `QueryAsOfTime`.
    member transaction_id : ::String, "TransactionId"

    # The time as of when to read the governed table contents. If not set,
    # the most recent transaction commit time is used. Cannot be specified
    # along with `TransactionId`.
    member query_as_of_time : ::Time, "QueryAsOfTime", converter: AWS::JSON::EpochSecondsConverter

    # A predicate to filter the objects returned based on the partition keys
    # defined in the governed table.
    #
    # - The comparison operators supported are: =, >, =,
    # - The logical operators supported are: AND
    # - The data types supported are integer, long, date(yyyy-MM-dd),
    #   timestamp(yyyy-MM-dd HH:mm:ssXXX or yyyy-MM-dd HH:mm:ss"), string
    #   and decimal.
    member partition_predicate : ::String, "PartitionPredicate"

    # Specifies how many values to return in a page.
    member max_results : ::Int32, "MaxResults"

    # A continuation token if this is not the first call to retrieve these
    # objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTableObjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects organized by partition keys.
    member objects : ::Array(AWS::LakeFormation::PartitionObjects), "Objects"

    # A continuation token indicating whether additional data is available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetTemporaryDataLocationCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time period, between 900 and 43,200 seconds, for the timeout of
    # the temporary credentials.
    member duration_seconds : ::Int32, "DurationSeconds"

    member audit_context : AWS::LakeFormation::AuditContext, "AuditContext"

    # The Amazon S3 data location that you want to access.
    member data_locations : ::Array(::String), "DataLocations"

    # The credential scope is determined by the caller's Lake Formation
    # permission on the associated table. Credential scope can be either:
    #
    # - READ - Provides read-only access to the data location.
    # - READ_WRITE - Provides both read and write access to the data
    #   location.
    member credentials_scope : (AWS::LakeFormation::CredentialsScope | ::String), "CredentialsScope", converter: AWS::LakeFormation::Converters::CredentialsScope

    define_shape_methods
  end

  class GetTemporaryDataLocationCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member credentials : AWS::LakeFormation::TemporaryCredentials, "Credentials"

    # Refers to the Amazon S3 locations that can be accessed through the
    # `GetTemporaryCredentialsForLocation` API operation.
    member accessible_data_locations : ::Array(::String), "AccessibleDataLocations"

    # The credential scope is determined by the caller's Lake Formation
    # permission on the associated table. Credential scope can be either:
    #
    # - READ - Provides read-only access to the data location.
    # - READ_WRITE - Provides both read and write access to the data
    #   location.
    member credentials_scope : (AWS::LakeFormation::CredentialsScope | ::String), "CredentialsScope", converter: AWS::LakeFormation::Converters::CredentialsScope

    define_shape_methods
  end

  class GetTemporaryGlueFunctionCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user-defined function whose artifacts you want to
    # download, in the format
    # `arn:aws:glue:region:account-id:userDefinedFunction/database-name/function-name`.
    member user_defined_function_arn : ::String, "UserDefinedFunctionArn", required: true

    # Context for the request, such as the column names and query ID, that
    # Lake Formation uses for auditing.
    member audit_context : AWS::LakeFormation::AuditContext, "AuditContext"

    define_shape_methods
  end

  class GetTemporaryGlueFunctionCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID for the temporary credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The secret key for the temporary credentials.
    member secret_access_key : ::String, "SecretAccessKey"

    # The session token for the temporary credentials.
    member session_token : ::String, "SessionToken"

    # The date and time when the temporary credentials expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetTemporaryGluePartitionCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the partitions' table.
    member table_arn : ::String, "TableArn", required: true

    # **Required.**
    # A list of partition values identifying a single partition.
    member partition : AWS::LakeFormation::PartitionValueList, "Partition", required: true

    # Filters the request based on the user having been granted a list of
    # specified permissions on the requested resource(s).
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # The time period, between 900 and 21,600 seconds, for the timeout of
    # the temporary credentials.
    member duration_seconds : ::Int32, "DurationSeconds"

    # A structure representing context to access a resource (column names,
    # query ID, etc).
    member audit_context : AWS::LakeFormation::AuditContext, "AuditContext"

    # A list of supported permission types for the partition. Valid values
    # are `COLUMN_PERMISSION` and `CELL_FILTER_PERMISSION`.
    member supported_permission_types : ::Array((AWS::LakeFormation::PermissionType | ::String)), "SupportedPermissionTypes", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::PermissionType)

    define_shape_methods
  end

  class GetTemporaryGluePartitionCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID for the temporary credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The secret key for the temporary credentials.
    member secret_access_key : ::String, "SecretAccessKey"

    # The session token for the temporary credentials.
    member session_token : ::String, "SessionToken"

    # The date and time when the temporary credentials expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetTemporaryGlueTableCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifying a table in the Data Catalog for the temporary
    # credentials request.
    member table_arn : ::String, "TableArn", required: true

    # Filters the request based on the user having been granted a list of
    # specified permissions on the requested resource(s).
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # The time period, between 900 and 21,600 seconds, for the timeout of
    # the temporary credentials.
    member duration_seconds : ::Int32, "DurationSeconds"

    # A structure representing context to access a resource (column names,
    # query ID, etc).
    member audit_context : AWS::LakeFormation::AuditContext, "AuditContext"

    # A list of supported permission types for the table. Valid values are
    # `COLUMN_PERMISSION` and `CELL_FILTER_PERMISSION`.
    member supported_permission_types : ::Array((AWS::LakeFormation::PermissionType | ::String)), "SupportedPermissionTypes", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::PermissionType)

    # The Amazon S3 path for the table.
    member s3_path : ::String, "S3Path"

    # A structure used as a protocol between query engines and Lake
    # Formation or Glue. Contains both a Lake Formation generated
    # authorization identifier and information from the request's
    # authorization context.
    member query_session_context : AWS::LakeFormation::QuerySessionContext, "QuerySessionContext"

    define_shape_methods
  end

  class GetTemporaryGlueTableCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID for the temporary credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The secret key for the temporary credentials.
    member secret_access_key : ::String, "SecretAccessKey"

    # The session token for the temporary credentials.
    member session_token : ::String, "SessionToken"

    # The date and time when the temporary credentials expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon S3 path for the temporary credentials.
    member vended_s3_path : ::Array(::String), "VendedS3Path"

    define_shape_methods
  end

  class GetWorkUnitResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the plan query operation for which to get results.
    member query_id : ::String, "QueryId", required: true

    # **Required.**
    # The work unit ID for which to get results. Value generated by
    # enumerating `WorkUnitIdMin` to `WorkUnitIdMax` (inclusive) from the
    # `WorkUnitRange` in the output of `GetWorkUnits`.
    member work_unit_id : ::Int64, "WorkUnitId", required: true

    # **Required.**
    # A work token used to query the execution service. Token output from
    # `GetWorkUnits`.
    member work_unit_token : ::String, "WorkUnitToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_id="
      @query_id.inspect(io)
      io << ", work_unit_id="
      @work_unit_id.inspect(io)
      io << ", work_unit_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure for the output.
  class GetWorkUnitResultsResponse
    include ::JSON::Serializable

    # Rows returned from the `GetWorkUnitResults` operation as a stream of
    # Apache Arrow v1.0 messages.
    @[::JSON::Field(key: "ResultStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @result_stream : ::IO? = nil
    define_field_accessors(result_stream, ::IO)

    def initialize(
      @result_stream : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.result_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.result_stream = __body_io
      result
    end
  end

  class GetWorkUnitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A continuation token, if this is a continuation call.
    member next_token : ::String, "NextToken"

    # The size of each page to get in the Amazon Web Services service call.
    # This does not affect the number of items returned in the command's
    # output. Setting a smaller page size results in more calls to the
    # Amazon Web Services service, retrieving fewer items in each call. This
    # can help prevent the Amazon Web Services service calls from timing
    # out.
    member page_size : ::Int32, "PageSize"

    # **Required.**
    # The ID of the plan query operation.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  # A structure for the output.
  class GetWorkUnitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the plan query operation.
    member query_id : ::String, "QueryId", required: true

    # **Required.**
    # A `WorkUnitRangeList` object that specifies the valid range of work
    # unit IDs for querying the execution service.
    member work_unit_ranges : ::Array(AWS::LakeFormation::WorkUnitRange), "WorkUnitRanges", required: true

    # A continuation token for paginating the returned list of tokens,
    # returned if the current segment of the list is not the last.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct GlueEncryptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An encryption operation failed.
  class GlueEncryptionException < ServiceError
    json_error GlueEncryptionExceptionPayload, message: message, message_key: "Message"
  end

  class GrantPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The principal to be granted the permissions on the resource. Supported
    # principals are IAM users or IAM roles, and they are defined by their
    # principal type and their ARN.
    #
    # Note that if you define a resource with a particular ARN, then later
    # delete, and recreate a resource with that same ARN, the resource
    # maintains the permissions already granted.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal", required: true

    # **Required.**
    # The resource to which permissions are to be granted. Resources in Lake
    # Formation are the Data Catalog, databases, and tables.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # **Required.**
    # The permissions granted to the principal on the resource. Lake
    # Formation defines privileges to grant and revoke access to metadata in
    # the Data Catalog and data organized in underlying data storage such as
    # Amazon S3. Lake Formation requires that each principal be authorized
    # to perform a specific task on Lake Formation resources.
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission), required: true

    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates a list of the granted permissions that the principal may
    # pass to other users. These permissions may only be a subset of the
    # permissions granted in the `Privileges`.
    member permissions_with_grant_option : ::Array((AWS::LakeFormation::Permission | ::String)), "PermissionsWithGrantOption", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    define_shape_methods
  end

  class GrantPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # This structure contains settings for a session with a propagated
  # identity from an external IdP. It includes `Scope` and
  # `UseIAMRoleGrants`.
  #
  # You can update the fields independently with `PutDataLakeSettings`. If
  # you omit a field, Lake Formation preserves its stored value.
  #
  # If you have not stored IdP settings, `GetDataLakeSettings` omits
  # `IdpSettings`. Lake Formation uses an empty `Scope` and `true` for
  # `UseIAMRoleGrants` as defaults.
  class IdpSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this list to identify trusted external accounts whose IAM roles
    # carry a propagated identity. This trust applies when sessions use
    # permissions that your account issues. Omit a scope entry for IAM roles
    # in your own account.
    #
    # You can include up to 100 unique entries. Each
    # `DataLakePrincipalIdentifier` must contain one of the following:
    #
    # - An Amazon Web Services account ID - Identifies a single account.
    # - An organization ARN - Identifies the accounts in an organization.
    # - An organizational unit (OU) ARN - Identifies the accounts in an OU.
    #
    # For new organization or OU entries, specify your own organization or
    # one of its OUs.
    #
    # To replace the stored scope, supply a list in `PutDataLakeSettings`.
    # To preserve the stored scope, omit `Scope`. To clear the scope, supply
    # an empty list.
    member scope : ::Array(AWS::LakeFormation::DataLakePrincipal), "Scope"

    # Specifies whether Lake Formation includes IAM role permissions when
    # authorizing a session with a propagated identity. This setting applies
    # to permissions that your account grants to the session's IAM role.
    #
    # You can specify the following values:
    #
    # - `true` (default) - Lake Formation combines applicable permissions
    #   for the session's IAM role with permissions applicable to the
    #   propagated identity.
    # - `false` - Lake Formation excludes the IAM role permissions and
    #   continues to evaluate permissions applicable to the propagated
    #   identity.
    #
    # Lake Formation uses the setting of the account that issues each grant.
    # If a producer account grants permissions directly to a consumer
    # account's IAM role, Lake Formation uses the producer's setting. If the
    # consumer account re-grants permissions to that IAM role, Lake
    # Formation uses the consumer's setting.
    #
    # To keep the stored value, omit `UseIAMRoleGrants` from your
    # `PutDataLakeSettings` request. Lake Formation preserves `Scope` unless
    # you also supply that field.
    member use_iam_role_grants : ::Bool, "UseIAMRoleGrants"

    define_shape_methods
  end

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service error occurred.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input provided was not valid.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that allows an admin to grant user permissions on certain
  # conditions. For example, granting a role access to all columns that do
  # not have the LF-tag 'PII' in tables that have the LF-tag 'Prod'.
  class LFTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # A list of possible values an attribute can take.
    #
    # The maximum number of values that can be defined for a LF-Tag is 1000.
    # A single API call supports 50 values. You can use multiple API calls
    # to add more values.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  # A structure containing an error related to a `TagResource` or
  # `UnTagResource` operation.
  class LFTagError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-name of the LF-tag.
    member lf_tag : AWS::LakeFormation::LFTagPair, "LFTag"

    # An error that occurred with the attachment or detachment of the
    # LF-tag.
    member error : AWS::LakeFormation::ErrorDetail, "Error"

    define_shape_methods
  end

  # A structure consists LF-Tag expression name and catalog ID.
  class LFTagExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for saved the LF-Tag expression.
    member name : ::String, "Name"

    # A structure that contains information about the LF-Tag expression.
    member description : ::String, "Description"

    # The identifier for the Data Catalog. By default, the account ID.
    member catalog_id : ::String, "CatalogId"

    # A logical expression composed of one or more LF-Tags.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression"

    define_shape_methods
  end

  # A structure containing a LF-Tag expression (keys and values).
  class LFTagExpressionResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the LF-Tag expression to grant permissions on.
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog. By default, the account ID.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  # A structure containing an LF-tag key and values for a resource.
  class LFTagKeyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # A list of possible values an attribute can take.
    member tag_values : ::Array(::String), "TagValues", required: true

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  # A structure containing an LF-tag key-value pair.
  class LFTagPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key-name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # A list of possible values an attribute can take.
    member tag_values : ::Array(::String), "TagValues", required: true

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  # A structure containing a list of LF-tag conditions or saved LF-Tag
  # expressions that apply to a resource's LF-tag policy.
  class LFTagPolicyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource type for which the LF-tag policy applies.
    member resource_type : (AWS::LakeFormation::ResourceType | ::String), "ResourceType", converter: AWS::LakeFormation::Converters::ResourceType, required: true

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # A list of LF-tag conditions or a saved expression that apply to the
    # resource's LF-tag policy.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression", default: ::Array(AWS::LakeFormation::LFTag).new

    # If provided, permissions are granted to the Data Catalog resources
    # whose assigned LF-Tags match the expression body of the saved
    # expression under the provided `ExpressionName`.
    member expression_name : ::String, "ExpressionName"

    define_shape_methods
  end

  # A single principal-resource pair that has Lake Formation permissins
  # enforced.
  class LakeFormationOptInsInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource : AWS::LakeFormation::Resource, "Resource"

    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # A Lake Formation condition, which applies to permissions and opt-ins
    # that contain an expression.
    member condition : AWS::LakeFormation::Condition, "Condition"

    # The last modified date and time of the record.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The user who updated the record.
    member last_updated_by : ::String, "LastUpdatedBy"

    define_shape_methods
  end

  class ListDataCellsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A table in the Glue Data Catalog.
    member table : AWS::LakeFormation::TableResource, "Table"

    # A continuation token, if this is a continuation call.
    member next_token : ::String, "NextToken"

    # The maximum size of the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDataCellsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `DataCellFilter` structures.
    member data_cells_filters : ::Array(AWS::LakeFormation::DataCellsFilter), "DataCellsFilters"

    # A continuation token, if not all requested data cell filters have been
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLFTagExpressionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID.
    member catalog_id : ::String, "CatalogId"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLFTagExpressionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logical expressions composed of one more LF-Tag key-value pairs.
    member lf_tag_expressions : ::Array(AWS::LakeFormation::LFTagExpression), "LFTagExpressions"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLFTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # If resource share type is `ALL`, returns both in-account LF-tags and
    # shared LF-tags that the requester has permission to view. If resource
    # share type is `FOREIGN`, returns all share LF-tags that the requester
    # can view. If no resource share type is passed, lists LF-tags in the
    # given catalog ID that the requester has permission to view.
    member resource_share_type : (AWS::LakeFormation::ResourceShareType | ::String), "ResourceShareType", converter: AWS::LakeFormation::Converters::ResourceShareType

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLFTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of LF-tags that the requested has permission to view.
    member lf_tags : ::Array(AWS::LakeFormation::LFTagPair), "LFTags"

    # A continuation token, present if the current list segment is not the
    # last.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLakeFormationOptInsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # A structure for the resource.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLakeFormationOptInsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of principal-resource pairs that have Lake Formation permissins
    # enforced.
    member lake_formation_opt_ins_info_list : ::Array(AWS::LakeFormation::LakeFormationOptInsInfo), "LakeFormationOptInsInfoList"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # Specifies a principal to filter the permissions returned.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # Specifies a resource type to filter the permissions returned.
    member resource_type : (AWS::LakeFormation::DataLakeResourceType | ::String), "ResourceType", converter: AWS::LakeFormation::Converters::DataLakeResourceType

    # A resource where you will get a list of the principal permissions.
    #
    # This operation does not support getting privileges on a table with
    # columns. Instead, call this operation on the table, and the operation
    # returns the table and the table w columns.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # Indicates that related permissions should be included in the results
    # when listing permissions on a table resource.
    #
    # Set the field to `TRUE` to show the cell filters on a table resource.
    # Default is `FALSE`. The Principal parameter must not be specified when
    # requesting cell filter information.
    member include_related : ::String, "IncludeRelated"

    define_shape_methods
  end

  class ListPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of principals and their permissions on the resource for the
    # specified principal and resource types.
    member principal_resource_permissions : ::Array(AWS::LakeFormation::PrincipalResourcePermissions), "PrincipalResourcePermissions"

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRLSPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of row-level security policies to return in a
    # single response.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is a continuation call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRLSPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `RLSPolicy` structures.
    member rls_policies : ::Array(AWS::LakeFormation::RLSPolicy), "RLSPolicies"

    # A continuation token, if not all row-level security policies have been
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRLSPolicyAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If specified, returns only the attachments for the given resource.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # If specified, returns only the attachments for the given principal.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # If specified, returns only the attachments for the row-level security
    # policy with this name.
    member policy_name : ::String, "PolicyName"

    # The maximum number of attachments to return in a single response.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is a continuation call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRLSPolicyAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `RLSPolicyAttachment` structures.
    member rls_policy_attachments : ::Array(AWS::LakeFormation::RLSPolicyAttachment), "RLSPolicyAttachments"

    # A continuation token, if not all attachments have been returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Any applicable row-level and/or column-level filtering conditions for
    # the resources.
    member filter_condition_list : ::Array(AWS::LakeFormation::FilterCondition), "FilterConditionList"

    # The maximum number of resource results.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is not the first call to retrieve these
    # resources.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the data lake resources.
    member resource_info_list : ::Array(AWS::LakeFormation::ResourceInfo), "ResourceInfoList"

    # A continuation token, if this is not the first call to retrieve these
    # resources.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTableStorageOptimizersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Catalog ID of the table.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # Name of the database where the table is present.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # Name of the table.
    member table_name : ::String, "TableName", required: true

    # The specific type of storage optimizers to list. The supported value
    # is `compaction`.
    member storage_optimizer_type : (AWS::LakeFormation::OptimizerType | ::String), "StorageOptimizerType", converter: AWS::LakeFormation::Converters::OptimizerType

    # The number of storage optimizers to return on each call.
    member max_results : ::Int32, "MaxResults"

    # A continuation token, if this is a continuation call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTableStorageOptimizersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the storage optimizers associated with a table.
    member storage_optimizer_list : ::Array(AWS::LakeFormation::StorageOptimizer), "StorageOptimizerList"

    # A continuation token for paginating the returned list of tokens,
    # returned if the current segment of the list is not the last.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTransactionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The catalog for which to list transactions. Defaults to the account ID
    # of the caller.
    member catalog_id : ::String, "CatalogId"

    # A filter indicating the status of transactions to return. Options are
    # ALL | COMPLETED | COMMITTED | ABORTED | ACTIVE. The default is `ALL`.
    member status_filter : (AWS::LakeFormation::TransactionStatusFilter | ::String), "StatusFilter", converter: AWS::LakeFormation::Converters::TransactionStatusFilter

    # The maximum number of transactions to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # A continuation token if this is not the first call to retrieve
    # transactions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTransactionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of transactions. The record for each transaction is a
    # `TransactionDescription` object.
    member transactions : ::Array(AWS::LakeFormation::TransactionDescription), "Transactions"

    # A continuation token indicating whether additional data is available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct OperationTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation timed out.
  class OperationTimeoutException < ServiceError
    json_error OperationTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::OptimizerType, OptimizerType,
    {Compaction, "COMPACTION", ""},
    {GarbageCollection, "GARBAGE_COLLECTION", ""},
    {Generic, "ALL", ""},
  )

  # A structure containing a list of partition values and table objects.
  class PartitionObjects
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of partition values.
    member partition_values : ::Array(::String), "PartitionValues"

    # A list of table objects
    member objects : ::Array(AWS::LakeFormation::TableObject), "Objects"

    define_shape_methods
  end

  # Contains a list of values defining partitions.
  class PartitionValueList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of partition values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::Permission, Permission,
    {All, "ALL", ""},
    {Select, "SELECT", ""},
    {Alter, "ALTER", ""},
    {Drop, "DROP", ""},
    {Delete, "DELETE", ""},
    {Insert, "INSERT", ""},
    {Describe, "DESCRIBE", ""},
    {CreateDatabase, "CREATE_DATABASE", ""},
    {CreateTable, "CREATE_TABLE", ""},
    {DataLocationAccess, "DATA_LOCATION_ACCESS", ""},
    {CreateLfTag, "CREATE_LF_TAG", ""},
    {Associate, "ASSOCIATE", ""},
    {GrantWithLfTagExpression, "GRANT_WITH_LF_TAG_EXPRESSION", ""},
    {CreateLfTagExpression, "CREATE_LF_TAG_EXPRESSION", ""},
    {CreateCatalog, "CREATE_CATALOG", ""},
    {SuperUser, "SUPER_USER", ""},
    {Execute, "EXECUTE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::PermissionType, PermissionType,
    {ColumnPermission, "COLUMN_PERMISSION", ""},
    {CellFilterPermission, "CELL_FILTER_PERMISSION", ""},
    {NestedPermission, "NESTED_PERMISSION", ""},
    {NestedCellPermission, "NESTED_CELL_PERMISSION", ""},
  )

  struct PermissionTypeMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The engine does not support filtering data based on the enforced
  # permissions. For example, if you call the
  # `GetTemporaryGlueTableCredentials` operation with
  # `SupportedPermissionType` equal to `ColumnPermission`, but cell-level
  # permissions exist on the table, this exception is thrown.
  class PermissionTypeMismatchException < ServiceError
    json_error PermissionTypeMismatchExceptionPayload, message: message, message_key: "Message"
  end

  # Statistics related to the processing of a query statement.
  class PlanningStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An estimate of the data that was scanned in bytes.
    member estimated_data_to_scan_bytes : ::Int64, "EstimatedDataToScanBytes", default: 0_i64

    # The time that it took to process the request.
    member planning_time_millis : ::Int64, "PlanningTimeMillis", default: 0_i64

    # The time the request was in queue to be processed.
    member queue_time_millis : ::Int64, "QueueTimeMillis", default: 0_i64

    # The number of work units generated.
    member work_units_generated_count : ::Int64, "WorkUnitsGeneratedCount", default: 0_i64

    define_shape_methods
  end

  # Permissions granted to a principal.
  class PrincipalPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The principal who is granted permissions.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The permissions that are granted to the principal.
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    define_shape_methods
  end

  # The permissions granted or revoked on a resource.
  class PrincipalResourcePermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Data Lake principal to be granted or revoked permissions.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The resource where permissions are to be granted or revoked.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # A Lake Formation condition, which applies to permissions and opt-ins
    # that contain an expression.
    member condition : AWS::LakeFormation::Condition, "Condition"

    # The permissions to be granted or revoked on the resource.
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # Indicates whether to grant the ability to grant permissions (as a
    # subset of permissions granted).
    member permissions_with_grant_option : ::Array((AWS::LakeFormation::Permission | ::String)), "PermissionsWithGrantOption", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    # This attribute can be used to return any additional details of
    # `PrincipalResourcePermissions`. Currently returns only as a RAM
    # resource share ARN.
    member additional_details : AWS::LakeFormation::DetailsMap, "AdditionalDetails"

    # The date and time when the resource was last updated.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The user who updated the record.
    member last_updated_by : ::String, "LastUpdatedBy"

    define_shape_methods
  end

  class PutDataLakeSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A structure representing a list of Lake Formation principals
    # designated as data lake administrators.
    member data_lake_settings : AWS::LakeFormation::DataLakeSettings, "DataLakeSettings", required: true

    define_shape_methods
  end

  class PutDataLakeSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure containing information about the query plan.
  class QueryPlanningContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The database containing the table.
    member database_name : ::String, "DatabaseName", required: true

    # The ID of the Data Catalog where the partition in question resides. If
    # none is provided, the Amazon Web Services account ID is used by
    # default.
    member catalog_id : ::String, "CatalogId"

    # The time as of when to read the table contents. If not set, the most
    # recent transaction commit time will be used. Cannot be specified along
    # with `TransactionId`.
    member query_as_of_time : ::Time, "QueryAsOfTime", converter: AWS::JSON::EpochSecondsConverter

    # A map consisting of key-value pairs.
    member query_parameters : ::Hash(::String, ::String), "QueryParameters"

    # The transaction ID at which to read the table contents. If this
    # transaction is not committed, the read will be treated as part of that
    # transaction and will see its writes. If this transaction has aborted,
    # an error will be returned. If not set, defaults to the most recent
    # committed transaction. Cannot be specified along with `QueryAsOfTime`.
    member transaction_id : ::String, "TransactionId"

    define_shape_methods
  end

  # A structure used as a protocol between query engines and Lake Formation
  # or Glue. Contains both a Lake Formation generated authorization
  # identifier and information from the request's authorization context.
  #
  # For more information about how to utilize QuerySessionContext, see [Lake
  # Formation workflow for application integration API
  # operations](https://docs.aws.amazon.com/lake-formation/latest/dg/api-overview.html)
  # in the developer guide.
  class QuerySessionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier generated by the query engine for the query.
    member query_id : ::String, "QueryId"

    # A timestamp provided by the query engine for when the query started.
    member query_start_time : ::Time, "QueryStartTime", converter: AWS::JSON::EpochSecondsConverter

    # An identifier string for the consumer cluster.
    member cluster_id : ::String, "ClusterId"

    # A cryptographically generated query identifier generated by Glue or
    # Lake Formation.
    member query_authorization_id : ::String, "QueryAuthorizationId"

    # An opaque string-string map passed by the query engine.
    member additional_context : ::Hash(::String, ::String), "AdditionalContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::QueryStateString, QueryStateString,
    {Pending, "PENDING", ""},
    {WorkunitsAvailable, "WORKUNITS_AVAILABLE", ""},
    {Error, "ERROR", ""},
    {Finished, "FINISHED", ""},
    {Expired, "EXPIRED", ""},
  )

  # A row-level security policy attached to a principal.
  class RLSContribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principal that the policy is attached to.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The resource that the policy is attached to.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # The name of the row-level security policy.
    member policy_name : ::String, "PolicyName"

    # How the policy applies to the principal, for example `Explicitly
    # Attached`.
    member issuing_source : ::String, "IssuingSource"

    # The condition of the attachment.
    member condition : AWS::LakeFormation::Condition, "Condition"

    define_shape_methods
  end

  # A structure that describes a row-level security policy, including the
  # columns its filter expression references and the filter expression
  # itself.
  class RLSPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the Data Catalog that contains the policy. By
    # default, the account ID.
    member catalog_id : ::String, "CatalogId"

    # The name of the row-level security policy.
    member name : ::String, "Name"

    # The list of columns that the filter expression references.
    member attachment_columns : ::Array(AWS::LakeFormation::Column), "AttachmentColumns"

    # The filter predicate, written in a SQL-like syntax, that determines
    # which rows are returned to the principal.
    member filter_expression : ::String, "FilterExpression"

    # Whether the row-level security policy can be evaluated. `VALID` means
    # that every lookup table and user-defined function the filter
    # expression references exists. `INVALID` means that a lookup table or
    # user-defined function the filter expression references was deleted.
    member status : (AWS::LakeFormation::RLSPolicyStatus | ::String), "Status", converter: AWS::LakeFormation::Converters::RLSPolicyStatus

    # The reason the row-level security policy is `INVALID`.
    # `REFERENCED_LOOKUP_TABLE_DELETED` means that a lookup table the filter
    # expression references was deleted. `REFERENCED_UDF_DELETED` means that
    # a user-defined function the filter expression references was deleted.
    # Not returned when the status is `VALID`.
    member status_reason : (AWS::LakeFormation::RLSPolicyStatusReason | ::String), "StatusReason", converter: AWS::LakeFormation::Converters::RLSPolicyStatusReason

    define_shape_methods
  end

  # A structure that describes the attachment of a row-level security policy
  # to a resource for a principal.
  class RLSPolicyAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the Data Catalog that contains the attachment. By
    # default, the account ID.
    member catalog_id : ::String, "CatalogId"

    # The name of the attached row-level security policy.
    member policy_name : ::String, "PolicyName"

    # The principal to which the attached policy applies.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal"

    # The resource to which the policy is attached.
    member resource : AWS::LakeFormation::Resource, "Resource"

    # A Lake Formation condition, which applies to the row-level security
    # policy attachment and contains an expression.
    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates whether this attachment is the default row-level security
    # policy for the resource.
    member default_rls_policy : ::Bool, "DefaultRLSPolicy"

    define_shape_methods
  end

  # A structure that identifies a row-level security policy as a resource,
  # used when granting permissions on the policy.
  class RLSPolicyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy.
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog that contains the policy. By
    # default, the account ID.
    member catalog_id : ::String, "CatalogId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::RLSPolicyStatus, RLSPolicyStatus,
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::RLSPolicyStatusReason, RLSPolicyStatusReason,
    {ReferencedUdfDeleted, "REFERENCED_UDF_DELETED", ""},
    {ReferencedLookupTableDeleted, "REFERENCED_LOOKUP_TABLE_DELETED", ""},
  )

  # Configuration for enabling trusted identity propagation with Redshift
  # Connect.
  class RedshiftConnect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization status for Redshift Connect. Valid values are
    # ENABLED or DISABLED.
    member authorization : (AWS::LakeFormation::ServiceAuthorization | ::String), "Authorization", converter: AWS::LakeFormation::Converters::ServiceAuthorization, required: true

    define_shape_methods
  end

  # A union structure representing different Redshift integration scopes.
  module RedshiftScopeUnion
    module Readers
      define_variant_readers(
        {as_redshift_connect, Variants::RedshiftConnect, AWS::LakeFormation::RedshiftConnect},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for Redshift Connect integration.
      class RedshiftConnect
        getter value : AWS::LakeFormation::RedshiftConnect

        def initialize(@value : AWS::LakeFormation::RedshiftConnect)
        end

        include Readers
        override_variant_reader(as_redshift_connect, AWS::LakeFormation::RedshiftConnect)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LakeFormation::RedshiftConnect.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RedshiftConnect | Unknown

    define_variant_factories(
      {redshift_connect, RedshiftConnect, AWS::LakeFormation::RedshiftConnect},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "RedshiftConnect" then Variants::RedshiftConnect.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RedshiftScopeUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RedshiftScopeUnion",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RedshiftConnect then "RedshiftConnect"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LakeFormation::RedshiftScopeUnion::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LakeFormation::RedshiftScopeUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LakeFormation::RedshiftScopeUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LakeFormation::RedshiftScopeUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LakeFormation::RedshiftScopeUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class RegisterResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # register.
    member resource_arn : ::String, "ResourceArn", required: true

    # Designates an Identity and Access Management (IAM) service-linked role
    # by registering this role with the Data Catalog. A service-linked role
    # is a unique type of IAM role that is linked directly to Lake
    # Formation.
    #
    # For more information, see [Using Service-Linked Roles for Lake
    # Formation](https://docs.aws.amazon.com/lake-formation/latest/dg/service-linked-roles.html).
    member use_service_linked_role : ::Bool, "UseServiceLinkedRole"

    # The identifier for the role that registers the resource.
    member role_arn : ::String, "RoleArn"

    # Whether or not the resource is a federated resource.
    member with_federation : ::Bool, "WithFederation"

    # Specifies whether the data access of tables pointing to the location
    # can be managed by both Lake Formation permissions as well as Amazon S3
    # bucket policies.
    member hybrid_access_enabled : ::Bool, "HybridAccessEnabled"

    # Grants the calling principal the permissions to perform all supported
    # Lake Formation operations on the registered data location.
    member with_privileged_access : ::Bool, "WithPrivilegedAccess"

    # The Amazon Web Services account that owns the Glue tables associated
    # with specific Amazon S3 locations.
    member expected_resource_owner_account : ::String, "ExpectedResourceOwnerAccount"

    define_shape_methods
  end

  class RegisterResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveLFTagsFromResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database, table, or column resource where you want to remove an
    # LF-tag.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # **Required.**
    # The LF-tags to be removed from the resource.
    member lf_tags : ::Array(AWS::LakeFormation::LFTagPair), "LFTags", required: true

    define_shape_methods
  end

  class RemoveLFTagsFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of failures to untag a resource.
    member failures : ::Array(AWS::LakeFormation::LFTagError), "Failures"

    define_shape_methods
  end

  # A structure for the resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # All resources of the specified type in a Data Catalog. When you grant
    # or revoke permissions on this resource, the principal must be a
    # user-defined function whose `GovernanceMode` is `LAKE_FORMATION`, and
    # the Data Catalog must be in your account.
    member any_resource : AWS::LakeFormation::AnyResource, "AnyResource"

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog : AWS::LakeFormation::CatalogResource, "Catalog"

    # The database for the resource. Unique to the Data Catalog. A database
    # is a set of associated table definitions organized into a logical
    # group. You can Grant and Revoke database permissions to a principal.
    member database : AWS::LakeFormation::DatabaseResource, "Database"

    # The table for the resource. A table is a metadata definition that
    # represents your data. You can Grant and Revoke table privileges to a
    # principal.
    member table : AWS::LakeFormation::TableResource, "Table"

    # The table with columns for the resource. A principal with permissions
    # to this resource can select metadata from the columns of a table in
    # the Data Catalog and the underlying data in Amazon S3.
    member table_with_columns : AWS::LakeFormation::TableWithColumnsResource, "TableWithColumns"

    # The location of an Amazon S3 path where permissions are granted or
    # revoked.
    member data_location : AWS::LakeFormation::DataLocationResource, "DataLocation"

    # A data cell filter.
    member data_cells_filter : AWS::LakeFormation::DataCellsFilterResource, "DataCellsFilter"

    # The LF-Tag key and values attached to a resource.
    member lf_tag : AWS::LakeFormation::LFTagKeyResource, "LFTag"

    # A list of LF-tag conditions or saved LF-Tag expressions that define a
    # resource's LF-tag policy.
    member lf_tag_policy : AWS::LakeFormation::LFTagPolicyResource, "LFTagPolicy"

    # LF-Tag expression resource. A logical expression composed of one or
    # more LF-Tag key:value pairs.
    member lf_tag_expression : AWS::LakeFormation::LFTagExpressionResource, "LFTagExpression"

    # A row-level security policy resource. Specify this when granting or
    # revoking permissions on a row-level security policy.
    member rls_policy : AWS::LakeFormation::RLSPolicyResource, "RLSPolicy"

    # The user-defined function that you want to grant or revoke permissions
    # on. The function's `GovernanceMode` must be `LAKE_FORMATION`. You can
    # grant the following permissions:
    #
    # - `EXECUTE` – Use the function in a job, and get credentials to
    #   download its artifacts.
    # - `DESCRIBE` – View the function's definition.
    # - `ALTER` – Update the function.
    # - `DROP` – Delete the function.
    # - `ALL` – All of the preceding permissions.
    member user_defined_function : AWS::LakeFormation::UserDefinedFunctionResource, "UserDefinedFunction"

    define_shape_methods
  end

  # A structure containing information about an Lake Formation resource.
  class ResourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The IAM role that registered a resource.
    member role_arn : ::String, "RoleArn"

    # The date and time the resource was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # Whether or not the resource is a federated resource.
    member with_federation : ::Bool, "WithFederation"

    # Indicates whether the data access of tables pointing to the location
    # can be managed by both Lake Formation permissions as well as Amazon S3
    # bucket policies.
    member hybrid_access_enabled : ::Bool, "HybridAccessEnabled"

    # Grants the calling principal the permissions to perform all supported
    # Lake Formation operations on the registered data location.
    member with_privileged_access : ::Bool, "WithPrivilegedAccess"

    # Indicates whether the registered role has sufficient permissions to
    # access registered Amazon S3 location. Verification Status can be one
    # of the following:
    #
    # - VERIFIED - Registered role has sufficient permissions to access
    #   registered Amazon S3 location.
    # - NOT_VERIFIED - Registered role does not have sufficient permissions
    #   to access registered Amazon S3 location.
    # - VERIFICATION_FAILED - Unable to verify if the registered role can
    #   access the registered Amazon S3 location.
    member verification_status : (AWS::LakeFormation::VerificationStatus | ::String), "VerificationStatus", converter: AWS::LakeFormation::Converters::VerificationStatus

    # The Amazon Web Services account that owns the Glue tables associated
    # with specific Amazon S3 locations.
    member expected_resource_owner_account : ::String, "ExpectedResourceOwnerAccount"

    define_shape_methods
  end

  struct ResourceNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error related to a resource which is not ready
  # for a transaction.
  class ResourceNotReadyException < ServiceError
    json_error ResourceNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNumberLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the problem.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource numerical limit was exceeded.
  class ResourceNumberLimitExceededException < ServiceError
    json_error ResourceNumberLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ResourceShareType, ResourceShareType,
    {Foreign, "FOREIGN", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ResourceType, ResourceType,
    {Database, "DATABASE", ""},
    {Table, "TABLE", ""},
  )

  class RevokePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The principal to be revoked permissions on the resource.
    member principal : AWS::LakeFormation::DataLakePrincipal, "Principal", required: true

    # **Required.**
    # The resource to which permissions are to be revoked.
    member resource : AWS::LakeFormation::Resource, "Resource", required: true

    # **Required.**
    # The permissions revoked to the principal on the resource. For
    # information about permissions, see [Security and Access Control to
    # Metadata and
    # Data](https://docs.aws.amazon.com/lake-formation/latest/dg/security-data-access.html).
    member permissions : ::Array((AWS::LakeFormation::Permission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission), required: true

    member condition : AWS::LakeFormation::Condition, "Condition"

    # Indicates a list of permissions for which to revoke the grant option
    # allowing the principal to pass permissions to other principals.
    member permissions_with_grant_option : ::Array((AWS::LakeFormation::Permission | ::String)), "PermissionsWithGrantOption", converter: ::JSON::ArrayConverter(AWS::LakeFormation::Converters::Permission)

    define_shape_methods
  end

  class RevokePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A PartiQL predicate.
  class RowFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter expression.
    member filter_expression : ::String, "FilterExpression"

    # A wildcard for all rows.
    member all_rows_wildcard : AWS::LakeFormation::AllRowsWildcard, "AllRowsWildcard"

    define_shape_methods
  end

  class SearchDatabasesByLFTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A list of conditions (`LFTag` structures) to search for in database
    # resources.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression", required: true

    define_shape_methods
  end

  class SearchDatabasesByLFTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A continuation token, present if the current list segment is not the
    # last.
    member next_token : ::String, "NextToken"

    # A list of databases that meet the LF-tag conditions.
    member database_list : ::Array(AWS::LakeFormation::TaggedDatabase), "DatabaseList"

    define_shape_methods
  end

  class SearchTablesByLFTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A continuation token, if this is not the first call to retrieve this
    # list.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # A list of conditions (`LFTag` structures) to search for in table
    # resources.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression", required: true

    define_shape_methods
  end

  class SearchTablesByLFTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A continuation token, present if the current list segment is not the
    # last. On the first run, if you include a not null (a value) token you
    # can get empty pages.
    member next_token : ::String, "NextToken"

    # A list of tables that meet the LF-tag conditions.
    member table_list : ::Array(AWS::LakeFormation::TaggedTable), "TableList"

    define_shape_methods
  end

  # Details about a principal's `SELECT` access on a table.
  class SelectActionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The columns the principal can access. Present only when access is
    # limited to some columns.
    member authorized_columns : ::Array(::String), "AuthorizedColumns"

    # The row filter that applies to the principal's access. Present only
    # when access is limited to some rows.
    member row_filter : AWS::LakeFormation::RowFilter, "RowFilter"

    # The row filter that applies to each column. Present only when
    # different row filters apply to different columns.
    member cell_filters : ::Array(AWS::LakeFormation::CellFilter), "CellFilters"

    define_shape_methods
  end

  # Authorization status for service integrations. Specify a value of
  # `ENABLED` or `DISABLED`.
  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::ServiceAuthorization, ServiceAuthorization,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A union structure representing different service integration types.
  module ServiceIntegrationUnion
    module Readers
      define_variant_readers(
        {as_redshift, Variants::Redshift, ::Array(AWS::LakeFormation::RedshiftScopeUnion::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Redshift service integration configuration.
      class Redshift
        getter value : ::Array(AWS::LakeFormation::RedshiftScopeUnion::Type)

        def initialize(@value : ::Array(AWS::LakeFormation::RedshiftScopeUnion::Type))
        end

        include Readers
        override_variant_reader(as_redshift, ::Array(AWS::LakeFormation::RedshiftScopeUnion::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::LakeFormation::RedshiftScopeUnion::Type
          pull.read_array { arr << AWS::LakeFormation::RedshiftScopeUnion.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::LakeFormation::RedshiftScopeUnion::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Redshift | Unknown

    define_variant_factories(
      {redshift, Redshift, ::Array(AWS::LakeFormation::RedshiftScopeUnion::Type)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "Redshift" then Variants::Redshift.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceIntegrationUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceIntegrationUnion",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Redshift then "Redshift"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LakeFormation::ServiceIntegrationUnion::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LakeFormation::ServiceIntegrationUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LakeFormation::ServiceIntegrationUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LakeFormation::ServiceIntegrationUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LakeFormation::ServiceIntegrationUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class StartQueryPlanningRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A structure containing information about the query plan.
    member query_planning_context : AWS::LakeFormation::QueryPlanningContext, "QueryPlanningContext", required: true

    # **Required.**
    # A PartiQL query statement used as an input to the planner service.
    member query_string : ::String, "QueryString", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_planning_context="
      @query_planning_context.inspect(io)
      io << ", query_string="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure for the output.
  class StartQueryPlanningResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the plan query operation can be used to fetch the actual
    # work unit descriptors that are produced as the result of the
    # operation. The ID is also used to get the query state and as an input
    # to the `Execute` operation.
    member query_id : ::String, "QueryId", required: true

    define_shape_methods
  end

  class StartTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether this transaction should be read only or read and
    # write. Writes made using a read-only transaction ID will be rejected.
    # Read-only transactions do not need to be committed.
    member transaction_type : (AWS::LakeFormation::TransactionType | ::String), "TransactionType", converter: AWS::LakeFormation::Converters::TransactionType

    define_shape_methods
  end

  class StartTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque identifier for the transaction.
    member transaction_id : ::String, "TransactionId"

    define_shape_methods
  end

  struct StatisticsNotReadyYetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error related to statistics not being ready.
  class StatisticsNotReadyYetException < ServiceError
    json_error StatisticsNotReadyYetExceptionPayload, message: message, message_key: "Message"
  end

  # A structure describing the configuration and details of a storage
  # optimizer.
  class StorageOptimizer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specific type of storage optimizer. The supported value is
    # `compaction`.
    member storage_optimizer_type : (AWS::LakeFormation::OptimizerType | ::String), "StorageOptimizerType", converter: AWS::LakeFormation::Converters::OptimizerType

    # A map of the storage optimizer configuration. Currently contains only
    # one key-value pair: `is_enabled` indicates true or false for
    # acceleration.
    member config : ::Hash(::String, ::String), "Config"

    # A message that contains information about any error (if present).
    #
    # When an acceleration result has an enabled status, the error message
    # is empty.
    #
    # When an acceleration result has a disabled status, the message
    # describes an error or simply indicates "disabled by the user".
    member error_message : ::String, "ErrorMessage"

    # A message that contains information about any warnings (if present).
    member warnings : ::String, "Warnings"

    # When an acceleration result has an enabled status, contains the
    # details of the last job run.
    member last_run_details : ::String, "LastRunDetails"

    define_shape_methods
  end

  # Specifies the details of a governed table.
  class TableObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 location of the object.
    member uri : ::String, "Uri"

    # The Amazon S3 ETag of the object. Returned by `GetTableObjects` for
    # validation and used to identify changes to the underlying data.
    member e_tag : ::String, "ETag"

    # The size of the Amazon S3 object in bytes.
    member size : ::Int64, "Size", default: 0_i64

    define_shape_methods
  end

  # A structure for the table object. A table is a metadata definition that
  # represents your data. You can Grant and Revoke table privileges to a
  # principal.
  class TableResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the database for the table. Unique to a Data Catalog. A
    # database is a set of associated table definitions organized into a
    # logical group. You can Grant and Revoke database privileges to a
    # principal.
    member database_name : ::String, "DatabaseName", required: true

    # The identifier for the Data Catalog. By default, it is the account ID
    # of the caller.
    member catalog_id : ::String, "CatalogId"

    # The name of the table.
    member name : ::String, "Name"

    # A wildcard object representing every table under a database.
    #
    # At least one of `TableResource$Name` or `TableResource$TableWildcard`
    # is required.
    member table_wildcard : AWS::LakeFormation::TableWildcard, "TableWildcard"

    define_shape_methods
  end

  # A wildcard object representing every table under a database.
  class TableWildcard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A structure for a table with columns object. This object is only used
  # when granting a SELECT permission.
  #
  # This object must take a value for at least one of `ColumnsNames`,
  # `ColumnsIndexes`, or `ColumnsWildcard`.
  class TableWithColumnsResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the database for the table with columns resource. Unique
    # to the Data Catalog. A database is a set of associated table
    # definitions organized into a logical group. You can Grant and Revoke
    # database privileges to a principal.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the table resource. A table is a metadata definition that
    # represents your data. You can Grant and Revoke table privileges to a
    # principal.
    member name : ::String, "Name", required: true

    # The identifier for the Data Catalog. By default, it is the account ID
    # of the caller.
    member catalog_id : ::String, "CatalogId"

    # The list of column names for the table. At least one of `ColumnNames`
    # or `ColumnWildcard` is required.
    member column_names : ::Array(::String), "ColumnNames"

    # A wildcard specified by a `ColumnWildcard` object. At least one of
    # `ColumnNames` or `ColumnWildcard` is required.
    member column_wildcard : AWS::LakeFormation::ColumnWildcard, "ColumnWildcard"

    define_shape_methods
  end

  # A structure describing a database resource with LF-tags.
  class TaggedDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A database that has LF-tags attached to it.
    member database : AWS::LakeFormation::DatabaseResource, "Database"

    # A list of LF-tags attached to the database.
    member lf_tags : ::Array(AWS::LakeFormation::LFTagPair), "LFTags"

    define_shape_methods
  end

  # A structure describing a table resource with LF-tags.
  class TaggedTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A table that has LF-tags attached to it.
    member table : AWS::LakeFormation::TableResource, "Table"

    # A list of LF-tags attached to the database where the table resides.
    member lf_tag_on_database : ::Array(AWS::LakeFormation::LFTagPair), "LFTagOnDatabase"

    # A list of LF-tags attached to the table.
    member lf_tags_on_table : ::Array(AWS::LakeFormation::LFTagPair), "LFTagsOnTable"

    # A list of LF-tags attached to columns in the table.
    member lf_tags_on_columns : ::Array(AWS::LakeFormation::ColumnLFTag), "LFTagsOnColumns"

    define_shape_methods
  end

  # A temporary set of credentials for an Lake Formation user. These
  # credentials are scoped down to only access the raw data sources that the
  # user has access to.
  #
  # The temporary security credentials consist of an access key and a
  # session token. The access key consists of an access key ID and a secret
  # key. When the credentials are created, they are associated with an IAM
  # access control policy that limits what the user can do when using the
  # credentials.
  class TemporaryCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access key ID for the temporary credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The secret key for the temporary credentials.
    member secret_access_key : ::String, "SecretAccessKey"

    # The session token for the temporary credentials.
    member session_token : ::String, "SessionToken"

    # The date and time when the temporary credentials expire.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error where the query request was throttled.
  class ThrottledException < ServiceError
    json_error ThrottledExceptionPayload, message: message, message_key: "Message"
  end

  struct TransactionCanceledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error related to a transaction that was
  # cancelled.
  class TransactionCanceledException < ServiceError
    json_error TransactionCanceledExceptionPayload, message: message, message_key: "Message"
  end

  struct TransactionCommitInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error related to a transaction commit that was
  # in progress.
  class TransactionCommitInProgressException < ServiceError
    json_error TransactionCommitInProgressExceptionPayload, message: message, message_key: "Message"
  end

  struct TransactionCommittedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error where the specified transaction has
  # already been committed and cannot be used for `UpdateTableObjects`.
  class TransactionCommittedException < ServiceError
    json_error TransactionCommittedExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that contains information about a transaction.
  class TransactionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the transaction.
    member transaction_id : ::String, "TransactionId"

    # A status of ACTIVE, COMMITTED, or ABORTED.
    member transaction_status : (AWS::LakeFormation::TransactionStatus | ::String), "TransactionStatus", converter: AWS::LakeFormation::Converters::TransactionStatus

    # The time when the transaction started.
    member transaction_start_time : ::Time, "TransactionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the transaction committed or aborted, if it is not
    # currently active.
    member transaction_end_time : ::Time, "TransactionEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::TransactionStatus, TransactionStatus,
    {Active, "ACTIVE", ""},
    {Committed, "COMMITTED", ""},
    {Aborted, "ABORTED", ""},
    {CommitInProgress, "COMMIT_IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::TransactionStatusFilter, TransactionStatusFilter,
    {All, "ALL", ""},
    {Completed, "COMPLETED", ""},
    {Active, "ACTIVE", ""},
    {Committed, "COMMITTED", ""},
    {Aborted, "ABORTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::TransactionType, TransactionType,
    {ReadAndWrite, "READ_AND_WRITE", ""},
    {ReadOnly, "READ_ONLY", ""},
  )

  class UpdateDataCellsFilterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `DataCellsFilter` structure containing information about the data
    # cells filter.
    member table_data : AWS::LakeFormation::DataCellsFilter, "TableData", required: true

    define_shape_methods
  end

  class UpdateDataCellsFilterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLFTagExpressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the LF-Tag expression.
    member name : ::String, "Name", required: true

    # The description with information about the saved LF-Tag expression.
    member description : ::String, "Description"

    # The identifier for the Data Catalog. By default, the account ID.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The LF-Tag expression body composed of one more LF-Tag key-value
    # pairs.
    member expression : ::Array(AWS::LakeFormation::LFTag), "Expression", required: true

    define_shape_methods
  end

  class UpdateLFTagExpressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLFTagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, and other control information to
    # manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The key-name for the LF-tag for which to add or delete values.
    member tag_key : ::String, "TagKey", required: true

    # A list of LF-tag values to delete from the LF-tag.
    member tag_values_to_delete : ::Array(::String), "TagValuesToDelete"

    # A list of LF-tag values to add from the LF-tag.
    member tag_values_to_add : ::Array(::String), "TagValuesToAdd"

    define_shape_methods
  end

  class UpdateLFTagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLakeFormationIdentityCenterConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the Data Catalog. By default, the account ID. The
    # Data Catalog is the persistent metadata store. It contains database
    # definitions, table definitions, view definitions, and other control
    # information to manage your Lake Formation environment.
    member catalog_id : ::String, "CatalogId"

    # A list of Amazon Web Services account IDs or Amazon Web Services
    # organization/organizational unit ARNs that are allowed to access to
    # access data managed by Lake Formation.
    #
    # If the `ShareRecipients` list includes valid values, then the resource
    # share is updated with the principals you want to have access to the
    # resources.
    #
    # If the `ShareRecipients` value is null, both the list of share
    # recipients and the resource share remain unchanged.
    #
    # If the `ShareRecipients` value is an empty list, then the existing
    # share recipients list will be cleared, and the resource share will be
    # deleted.
    member share_recipients : ::Array(AWS::LakeFormation::DataLakePrincipal), "ShareRecipients"

    # A list of service integrations for enabling trusted identity
    # propagation with external services such as Redshift.
    member service_integrations : ::Array(AWS::LakeFormation::ServiceIntegrationUnion::Type), "ServiceIntegrations", converter: AWS::LakeFormation::ServiceIntegrationUnion::JSONArrayConverter

    # Allows to enable or disable the IAM Identity Center connection.
    member application_status : (AWS::LakeFormation::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::LakeFormation::Converters::ApplicationStatus

    # A list of the account IDs of Amazon Web Services accounts of
    # third-party applications that are allowed to access data managed by
    # Lake Formation.
    member external_filtering : AWS::LakeFormation::ExternalFilteringConfiguration, "ExternalFiltering"

    define_shape_methods
  end

  class UpdateLakeFormationIdentityCenterConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRLSPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the row-level security policy to update.
    member name : ::String, "Name", required: true

    # The new filter predicate, written in a SQL-like syntax, that replaces
    # the policy's current filter expression.
    member filter_expression : ::String, "FilterExpression"

    define_shape_methods
  end

  class UpdateRLSPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new role to use for the given resource registered in Lake
    # Formation.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceArn", required: true

    # Whether or not the resource is a federated resource.
    member with_federation : ::Bool, "WithFederation"

    # Specifies whether the data access of tables pointing to the location
    # can be managed by both Lake Formation permissions as well as Amazon S3
    # bucket policies.
    member hybrid_access_enabled : ::Bool, "HybridAccessEnabled"

    # The Amazon Web Services account that owns the Glue tables associated
    # with specific Amazon S3 locations.
    member expected_resource_owner_account : ::String, "ExpectedResourceOwnerAccount"

    define_shape_methods
  end

  class UpdateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTableObjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The catalog containing the governed table to update. Defaults to the
    # caller’s account ID.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # The database containing the governed table to update.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The governed table to update.
    member table_name : ::String, "TableName", required: true

    # The transaction at which to do the write.
    member transaction_id : ::String, "TransactionId"

    # **Required.**
    # A list of `WriteOperation` objects that define an object to add to or
    # delete from the manifest for a governed table.
    member write_operations : ::Array(AWS::LakeFormation::WriteOperation), "WriteOperations", required: true

    define_shape_methods
  end

  class UpdateTableObjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTableStorageOptimizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Catalog ID of the table.
    member catalog_id : ::String, "CatalogId"

    # **Required.**
    # Name of the database where the table is present.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # Name of the table for which to enable the storage optimizer.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Name of the configuration for the storage optimizer.
    member storage_optimizer_config : ::Hash((AWS::LakeFormation::OptimizerType | ::String), ::Hash(::String, ::String)), "StorageOptimizerConfig", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LakeFormation::OptimizerType, AWS::JSON::IdentityConverter(::Hash(::String, ::String))), required: true

    define_shape_methods
  end

  class UpdateTableStorageOptimizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A response indicating the success of failure of the operation.
    member result : ::String, "Result"

    define_shape_methods
  end

  # Identifies a user-defined function, or all user-defined functions in a
  # database, as a resource that you can grant permissions on. You can grant
  # permissions only on functions whose `GovernanceMode` is
  # `LAKE_FORMATION`.
  class UserDefinedFunctionResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the database that contains the function.
    member database_name : ::String, "DatabaseName", required: true

    # The ID of the Data Catalog. By default, it's your account ID.
    member catalog_id : ::String, "CatalogId"

    # The name of the function.
    #
    # Exactly one of `UserDefinedFunctionResource$Name` or
    # `UserDefinedFunctionResource$UserDefinedFunctionWildcard` is required.
    member name : ::String, "Name"

    # A wildcard object representing every user-defined function in the
    # database, including functions created after the grant.
    #
    # Exactly one of `UserDefinedFunctionResource$Name` or
    # `UserDefinedFunctionResource$UserDefinedFunctionWildcard` is required.
    member user_defined_function_wildcard : AWS::LakeFormation::UserDefinedFunctionWildcard, "UserDefinedFunctionWildcard"

    define_shape_methods
  end

  # A wildcard object representing every user-defined function in a
  # database.
  class UserDefinedFunctionWildcard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LakeFormation::VerificationStatus, VerificationStatus,
    {Verified, "VERIFIED", ""},
    {VerificationFailed, "VERIFICATION_FAILED", ""},
    {NotVerified, "NOT_VERIFIED", ""},
  )

  # An object that defines an Amazon S3 object to be deleted if a
  # transaction cancels, provided that `VirtualPut` was called before
  # writing the object.
  class VirtualObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the Amazon S3 object. Must start with s3://
    member uri : ::String, "Uri", required: true

    # The ETag of the Amazon S3 object.
    member e_tag : ::String, "ETag"

    define_shape_methods
  end

  # Defines the valid range of work unit IDs for querying the execution
  # service.
  class WorkUnitRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines the maximum work unit ID in the range. The maximum value is
    # inclusive.
    member work_unit_id_max : ::Int64, "WorkUnitIdMax", default: 0_i64, required: true

    # **Required.**
    # Defines the minimum work unit ID in the range.
    member work_unit_id_min : ::Int64, "WorkUnitIdMin", default: 0_i64, required: true

    # **Required.**
    # A work token used to query the execution service.
    member work_unit_token : ::String, "WorkUnitToken", required: true

    define_shape_methods
  end

  struct WorkUnitsNotReadyYetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Contains details about an error related to work units not being ready.
  class WorkUnitsNotReadyYetException < ServiceError
    json_error WorkUnitsNotReadyYetExceptionPayload, message: message, message_key: "Message"
  end

  # Defines an object to add to or delete from a governed table.
  class WriteOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A new object to add to the governed table.
    member add_object : AWS::LakeFormation::AddObjectInput, "AddObject"

    # An object to delete from the governed table.
    member delete_object : AWS::LakeFormation::DeleteObjectInput, "DeleteObject"

    define_shape_methods
  end
end
