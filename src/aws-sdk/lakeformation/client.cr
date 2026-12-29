require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LakeFormation
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("lakeformation", config, sdk_id: "LakeFormation")
    end

    private RETRYABLE_ERRORS_GETQUERYSTATISTICS  = ::Set(::String){"ThrottledException"}
    private THROTTLING_ERRORS_GETQUERYSTATISTICS = ::Set(::String){"ThrottledException"}
    private RETRYABLE_ERRORS_GETWORKUNITRESULTS  = ::Set(::String){"ThrottledException"}
    private THROTTLING_ERRORS_GETWORKUNITRESULTS = ::Set(::String){"ThrottledException"}
    private RETRYABLE_ERRORS_STARTQUERYPLANNING  = ::Set(::String){"ThrottledException"}
    private THROTTLING_ERRORS_STARTQUERYPLANNING = ::Set(::String){"ThrottledException"}
    # Attaches one or more LF-tags to an existing resource.
    rest_operation add_lf_tags_to_resource, "AddLFTagsToResource", ::AWS::LakeFormation::AddLFTagsToResourceRequest, ::AWS::LakeFormation::AddLFTagsToResourceResponse, "POST", "/AddLFTagsToResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the effective access of a principal on a resource, and the
    # Lake Formation permissions and row-level security policies that
    # contributed to it.
    rest_operation analyze_access, "AnalyzeAccess", ::AWS::LakeFormation::AnalyzeAccessRequest, ::AWS::LakeFormation::AnalyzeAccessResponse, "POST", "/AnalyzeAccess",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Allows a caller to assume an IAM role decorated as the SAML user
    # specified in the SAML assertion included in the request. This
    # decoration allows Lake Formation to enforce access policies against
    # the SAML users and groups. This API operation requires SAML federation
    # setup in the caller’s account as it can only be called with valid
    # SAML assertions. Lake Formation does not scope down the permission of
    # the assumed role. All permissions attached to the role via the SAML
    # federation setup will be included in the role session.
    #
    # This decorated role is expected to access data in Amazon S3 by getting
    # temporary access from Lake Formation which is authorized via the
    # virtual API `GetDataAccess`. Therefore, all SAML roles that can be
    # assumed via `AssumeDecoratedRoleWithSAML` must at a minimum include
    # `lakeformation:GetDataAccess` in their role policies. A typical IAM
    # policy attached to such a role would include the following actions:
    #
    # - glue:*Database*
    # - glue:*Table*
    # - glue:*Partition*
    # - glue:*UserDefinedFunction*
    # - lakeformation:GetDataAccess
    rest_operation assume_decorated_role_with_saml, "AssumeDecoratedRoleWithSAML", ::AWS::LakeFormation::AssumeDecoratedRoleWithSAMLRequest, ::AWS::LakeFormation::AssumeDecoratedRoleWithSAMLResponse, "POST", "/AssumeDecoratedRoleWithSAML",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Attaches a row-level security policy to a resource for a principal.
    # When the principal queries the resource, Lake Formation applies the
    # policy's filter expression so that only the permitted rows are
    # returned.
    rest_operation attach_rls_policy, "AttachRLSPolicy", ::AWS::LakeFormation::AttachRLSPolicyRequest, ::AWS::LakeFormation::AttachRLSPolicyResponse, "POST", "/AttachRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Batch operation to grant permissions to the principal.
    rest_operation batch_grant_permissions, "BatchGrantPermissions", ::AWS::LakeFormation::BatchGrantPermissionsRequest, ::AWS::LakeFormation::BatchGrantPermissionsResponse, "POST", "/BatchGrantPermissions",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, OperationTimeoutException]

    # Batch operation to revoke permissions from the principal.
    rest_operation batch_revoke_permissions, "BatchRevokePermissions", ::AWS::LakeFormation::BatchRevokePermissionsRequest, ::AWS::LakeFormation::BatchRevokePermissionsResponse, "POST", "/BatchRevokePermissions",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidInputException, OperationTimeoutException]

    # Attempts to cancel the specified transaction. Returns an exception if
    # the transaction was previously committed.
    rest_operation cancel_transaction, "CancelTransaction", ::AWS::LakeFormation::CancelTransactionRequest, ::AWS::LakeFormation::CancelTransactionResponse, "POST", "/CancelTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, TransactionCommitInProgressException, TransactionCommittedException]

    # Attempts to commit the specified transaction. Returns an exception if
    # the transaction was previously aborted. This API action is idempotent
    # if called multiple times for the same transaction.
    rest_operation commit_transaction, "CommitTransaction", ::AWS::LakeFormation::CommitTransactionRequest, ::AWS::LakeFormation::CommitTransactionResponse, "POST", "/CommitTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, TransactionCanceledException]

    # Creates a data cell filter to allow one to grant access to certain
    # columns on certain rows.
    rest_operation create_data_cells_filter, "CreateDataCellsFilter", ::AWS::LakeFormation::CreateDataCellsFilterRequest, ::AWS::LakeFormation::CreateDataCellsFilterResponse, "POST", "/CreateDataCellsFilter",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates an IAM Identity Center connection with Lake Formation to allow
    # IAM Identity Center users and groups to access Data Catalog resources.
    rest_operation create_lake_formation_identity_center_configuration, "CreateLakeFormationIdentityCenterConfiguration", ::AWS::LakeFormation::CreateLakeFormationIdentityCenterConfigurationRequest, ::AWS::LakeFormation::CreateLakeFormationIdentityCenterConfigurationResponse, "POST", "/CreateLakeFormationIdentityCenterConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Enforce Lake Formation permissions for the given databases, tables,
    # and principals.
    rest_operation create_lake_formation_opt_in, "CreateLakeFormationOptIn", ::AWS::LakeFormation::CreateLakeFormationOptInRequest, ::AWS::LakeFormation::CreateLakeFormationOptInResponse, "POST", "/CreateLakeFormationOptIn",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates an LF-tag with the specified name and values.
    rest_operation create_lf_tag, "CreateLFTag", ::AWS::LakeFormation::CreateLFTagRequest, ::AWS::LakeFormation::CreateLFTagResponse, "POST", "/CreateLFTag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new LF-Tag expression with the provided name, description,
    # catalog ID, and expression body. This call fails if a LF-Tag
    # expression with the same name already exists in the caller’s account
    # or if the underlying LF-Tags don't exist. To call this API operation,
    # caller needs the following Lake Formation permissions:
    #
    # `CREATE_LF_TAG_EXPRESSION` on the root catalog resource.
    #
    # `GRANT_WITH_LF_TAG_EXPRESSION` on all underlying LF-Tag key:value
    # pairs included in the expression.
    rest_operation create_lf_tag_expression, "CreateLFTagExpression", ::AWS::LakeFormation::CreateLFTagExpressionRequest, ::AWS::LakeFormation::CreateLFTagExpressionResponse, "POST", "/CreateLFTagExpression",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a row-level security (RLS) policy. A row-level security policy
    # defines a filter expression that Lake Formation evaluates to determine
    # which rows of a table a principal is allowed to see. The policy is
    # created independently of any resource, and is later associated with a
    # resource and principal using `AttachRLSPolicy`.
    rest_operation create_rls_policy, "CreateRLSPolicy", ::AWS::LakeFormation::CreateRLSPolicyRequest, ::AWS::LakeFormation::CreateRLSPolicyResponse, "POST", "/CreateRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Deletes a data cell filter.
    rest_operation delete_data_cells_filter, "DeleteDataCellsFilter", ::AWS::LakeFormation::DeleteDataCellsFilterRequest, ::AWS::LakeFormation::DeleteDataCellsFilterResponse, "POST", "/DeleteDataCellsFilter",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes an IAM Identity Center connection with Lake Formation.
    rest_operation delete_lake_formation_identity_center_configuration, "DeleteLakeFormationIdentityCenterConfiguration", ::AWS::LakeFormation::DeleteLakeFormationIdentityCenterConfigurationRequest, ::AWS::LakeFormation::DeleteLakeFormationIdentityCenterConfigurationResponse, "POST", "/DeleteLakeFormationIdentityCenterConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Remove the Lake Formation permissions enforcement of the given
    # databases, tables, and principals.
    rest_operation delete_lake_formation_opt_in, "DeleteLakeFormationOptIn", ::AWS::LakeFormation::DeleteLakeFormationOptInRequest, ::AWS::LakeFormation::DeleteLakeFormationOptInResponse, "POST", "/DeleteLakeFormationOptIn",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes an LF-tag by its key name. The operation fails if the
    # specified tag key doesn't exist. When you delete an LF-Tag:
    #
    # - The associated LF-Tag policy becomes invalid.
    # - Resources that had this tag assigned will no longer have the tag
    #   policy applied to them.
    rest_operation delete_lf_tag, "DeleteLFTag", ::AWS::LakeFormation::DeleteLFTagRequest, ::AWS::LakeFormation::DeleteLFTagResponse, "POST", "/DeleteLFTag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes the LF-Tag expression. The caller must be a data lake admin or
    # have `DROP` permissions on the LF-Tag expression. Deleting a LF-Tag
    # expression will also delete all `LFTagPolicy` permissions referencing
    # the LF-Tag expression.
    rest_operation delete_lf_tag_expression, "DeleteLFTagExpression", ::AWS::LakeFormation::DeleteLFTagExpressionRequest, ::AWS::LakeFormation::DeleteLFTagExpressionResponse, "POST", "/DeleteLFTagExpression",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # For a specific governed table, provides a list of Amazon S3 objects
    # that will be written during the current transaction and that can be
    # automatically deleted if the transaction is canceled. Without this
    # call, no Amazon S3 objects are automatically deleted when a
    # transaction cancels.
    #
    # The Glue ETL library function `write_dynamic_frame.from_catalog()`
    # includes an option to automatically call `DeleteObjectsOnCancel`
    # before writes. For more information, see [Rolling Back Amazon S3
    # Writes](https://docs.aws.amazon.com/lake-formation/latest/dg/transactions-data-operations.html#rolling-back-writes).
    rest_operation delete_objects_on_cancel, "DeleteObjectsOnCancel", ::AWS::LakeFormation::DeleteObjectsOnCancelRequest, ::AWS::LakeFormation::DeleteObjectsOnCancelResponse, "POST", "/DeleteObjectsOnCancel",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException, TransactionCanceledException, TransactionCommittedException]

    # Deletes a row-level security policy. Any active attachments of the
    # policy are automatically removed as part of the deletion, so you do
    # not need to detach the policy first.
    rest_operation delete_rls_policy, "DeleteRLSPolicy", ::AWS::LakeFormation::DeleteRLSPolicyRequest, ::AWS::LakeFormation::DeleteRLSPolicyResponse, "POST", "/DeleteRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deregisters the resource as managed by the Data Catalog.
    #
    # When you deregister a path, Lake Formation removes the path from the
    # inline policy attached to your service-linked role.
    rest_operation deregister_resource, "DeregisterResource", ::AWS::LakeFormation::DeregisterResourceRequest, ::AWS::LakeFormation::DeregisterResourceResponse, "POST", "/DeregisterResource",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the instance ARN and application ARN for the connection.
    rest_operation describe_lake_formation_identity_center_configuration, "DescribeLakeFormationIdentityCenterConfiguration", ::AWS::LakeFormation::DescribeLakeFormationIdentityCenterConfigurationRequest, ::AWS::LakeFormation::DescribeLakeFormationIdentityCenterConfigurationResponse, "POST", "/DescribeLakeFormationIdentityCenterConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the current data access role for the given resource
    # registered in Lake Formation.
    rest_operation describe_resource, "DescribeResource", ::AWS::LakeFormation::DescribeResourceRequest, ::AWS::LakeFormation::DescribeResourceResponse, "POST", "/DescribeResource",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the details of a single transaction.
    rest_operation describe_transaction, "DescribeTransaction", ::AWS::LakeFormation::DescribeTransactionRequest, ::AWS::LakeFormation::DescribeTransactionResponse, "POST", "/DescribeTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Detaches a row-level security policy from a resource for a principal.
    # After the policy is detached, its filter expression is no longer
    # applied to the principal's queries on that resource.
    rest_operation detach_rls_policy, "DetachRLSPolicy", ::AWS::LakeFormation::DetachRLSPolicyRequest, ::AWS::LakeFormation::DetachRLSPolicyResponse, "POST", "/DetachRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Indicates to the service that the specified transaction is still
    # active and should not be treated as idle and aborted.
    #
    # Write transactions that remain idle for a long period are
    # automatically aborted unless explicitly extended.
    rest_operation extend_transaction, "ExtendTransaction", ::AWS::LakeFormation::ExtendTransactionRequest, ::AWS::LakeFormation::ExtendTransactionResponse, "POST", "/ExtendTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, TransactionCanceledException, TransactionCommitInProgressException, TransactionCommittedException]

    # Returns a data cells filter.
    rest_operation get_data_cells_filter, "GetDataCellsFilter", ::AWS::LakeFormation::GetDataCellsFilterRequest, ::AWS::LakeFormation::GetDataCellsFilterResponse, "POST", "/GetDataCellsFilter",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the identity of the invoking principal.
    rest_operation get_data_lake_principal, "GetDataLakePrincipal", ::AWS::LakeFormation::GetDataLakePrincipalRequest, ::AWS::LakeFormation::GetDataLakePrincipalResponse, "POST", "/GetDataLakePrincipal",
      errors: [AccessDeniedException, InternalServiceException, OperationTimeoutException]

    # Retrieves the list of the data lake administrators of a Lake
    # Formation-managed data lake.
    rest_operation get_data_lake_settings, "GetDataLakeSettings", ::AWS::LakeFormation::GetDataLakeSettingsRequest, ::AWS::LakeFormation::GetDataLakeSettingsResponse, "POST", "/GetDataLakeSettings",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Returns the Lake Formation permissions for a specified table or
    # database resource located at a path in Amazon S3.
    # `GetEffectivePermissionsForPath` will not return databases and tables
    # if the catalog is encrypted.
    rest_operation get_effective_permissions_for_path, "GetEffectivePermissionsForPath", ::AWS::LakeFormation::GetEffectivePermissionsForPathRequest, ::AWS::LakeFormation::GetEffectivePermissionsForPathResponse, "POST", "/GetEffectivePermissionsForPath",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a session context for one or more user-defined functions that
    # an integrated analytics engine runs together in a job. You must have
    # the `EXECUTE` permission on every function in the list.
    #
    # While the session context is in use, if you don't have full `SELECT`
    # permission on a table, the job can read the table only if every
    # function in the session has the `SELECT` permission on it. Lake
    # Formation enforces this check.
    #
    # To use this operation, you must have the `lakeformation:GetDataAccess`
    # permission.
    rest_operation get_glue_function_session_context, "GetGlueFunctionSessionContext", ::AWS::LakeFormation::GetGlueFunctionSessionContextRequest, ::AWS::LakeFormation::GetGlueFunctionSessionContextResponse, "POST", "/GetGlueFunctionSessionContext",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns an LF-tag definition.
    rest_operation get_lf_tag, "GetLFTag", ::AWS::LakeFormation::GetLFTagRequest, ::AWS::LakeFormation::GetLFTagResponse, "POST", "/GetLFTag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the details about the LF-Tag expression. The caller must be a
    # data lake admin or must have `DESCRIBE` permission on the LF-Tag
    # expression resource.
    rest_operation get_lf_tag_expression, "GetLFTagExpression", ::AWS::LakeFormation::GetLFTagExpressionRequest, ::AWS::LakeFormation::GetLFTagExpressionResponse, "POST", "/GetLFTagExpression",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the state of a query previously submitted. Clients are
    # expected to poll `GetQueryState` to monitor the current state of the
    # planning before retrieving the work units. A query state is only
    # visible to the principal that made the initial call to
    # `StartQueryPlanning`.
    rest_operation get_query_state, "GetQueryState", ::AWS::LakeFormation::GetQueryStateRequest, ::AWS::LakeFormation::GetQueryStateResponse, "POST", "/GetQueryState",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException],
      host_prefix: "query-"

    # Retrieves statistics on the planning and execution of a query.
    rest_operation get_query_statistics, "GetQueryStatistics", ::AWS::LakeFormation::GetQueryStatisticsRequest, ::AWS::LakeFormation::GetQueryStatisticsResponse, "POST", "/GetQueryStatistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ExpiredException, InternalServiceException, InvalidInputException, StatisticsNotReadyYetException, ThrottledException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERYSTATISTICS, throttling_error_codes: THROTTLING_ERRORS_GETQUERYSTATISTICS},
      host_prefix: "query-"

    # Returns the LF-tags applied to a resource.
    rest_operation get_resource_lf_tags, "GetResourceLFTags", ::AWS::LakeFormation::GetResourceLFTagsRequest, ::AWS::LakeFormation::GetResourceLFTagsResponse, "POST", "/GetResourceLFTags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the definition of a row-level security policy, including its
    # attachment columns and filter expression.
    rest_operation get_rls_policy, "GetRLSPolicy", ::AWS::LakeFormation::GetRLSPolicyRequest, ::AWS::LakeFormation::GetRLSPolicyResponse, "POST", "/GetRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the set of Amazon S3 objects that make up the specified
    # governed table. A transaction ID or timestamp can be specified for
    # time-travel queries.
    rest_operation get_table_objects, "GetTableObjects", ::AWS::LakeFormation::GetTableObjectsRequest, ::AWS::LakeFormation::GetTableObjectsResponse, "POST", "/GetTableObjects",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException, TransactionCanceledException, TransactionCommittedException]

    # Allows a user or application in a secure environment to access data in
    # a specific Amazon S3 location registered with Lake Formation by
    # providing temporary scoped credentials that are limited to the
    # requested data location and the caller's authorized access level.
    #
    # `GetDataAccess` is logged in CloudTrail whenever a principal requests
    # temporary data location credentials to access data in a data lake
    # location that is registered with Lake Formation.
    #
    # The API operation returns an error in the following scenarios:
    #
    # - The data location is not registered with Lake Formation.
    # - No Glue table is associated with the data location.
    # - The caller doesn't have required permissions on the associated
    #   table. The caller must have `SELECT` or `SUPER` permissions on the
    #   associated table, and credential vending for full table access must
    #   be enabled in the data lake settings. For more information, see
    #   [Application integration for full table
    #   access](https://docs.aws.amazon.com/lake-formation/latest/dg/full-table-credential-vending.html).
    # - The data location is in a different Amazon Web Services Region. Lake
    #   Formation doesn't support cross-Region access when vending
    #   credentials for a data location. Lake Formation only supports Amazon
    #   S3 paths registered within the same Region as the API call.
    rest_operation get_temporary_data_location_credentials, "GetTemporaryDataLocationCredentials", ::AWS::LakeFormation::GetTemporaryDataLocationCredentialsRequest, ::AWS::LakeFormation::GetTemporaryDataLocationCredentialsResponse, "POST", "/GetTemporaryDataLocationCredentials",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns temporary credentials that you can use to download the
    # artifacts of a user-defined function whose `GovernanceMode` is
    # `LAKE_FORMATION`. Lake Formation assumes the role that you registered
    # for the function's `ArtifactLocation`. The credentials have read-only
    # access to that location in Amazon S3.
    #
    # To use this operation, you must have the `EXECUTE` permission on the
    # function.
    rest_operation get_temporary_glue_function_credentials, "GetTemporaryGlueFunctionCredentials", ::AWS::LakeFormation::GetTemporaryGlueFunctionCredentialsRequest, ::AWS::LakeFormation::GetTemporaryGlueFunctionCredentialsResponse, "POST", "/GetTemporaryGlueFunctionCredentials",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # This API is identical to `GetTemporaryTableCredentials` except that
    # this is used when the target Data Catalog resource is of type
    # Partition. Lake Formation restricts the permission of the vended
    # credentials with the same scope down policy which restricts access to
    # a single Amazon S3 prefix.
    rest_operation get_temporary_glue_partition_credentials, "GetTemporaryGluePartitionCredentials", ::AWS::LakeFormation::GetTemporaryGluePartitionCredentialsRequest, ::AWS::LakeFormation::GetTemporaryGluePartitionCredentialsResponse, "POST", "/GetTemporaryGluePartitionCredentials",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, PermissionTypeMismatchException]

    # Allows a caller in a secure environment to assume a role with
    # permission to access Amazon S3. In order to vend such credentials,
    # Lake Formation assumes the role associated with a registered location,
    # for example an Amazon S3 bucket, with a scope down policy which
    # restricts the access to a single prefix.
    #
    # To call this API, the role that the service assumes must have
    # `lakeformation:GetDataAccess` permission on the resource.
    rest_operation get_temporary_glue_table_credentials, "GetTemporaryGlueTableCredentials", ::AWS::LakeFormation::GetTemporaryGlueTableCredentialsRequest, ::AWS::LakeFormation::GetTemporaryGlueTableCredentialsResponse, "POST", "/GetTemporaryGlueTableCredentials",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, PermissionTypeMismatchException]

    # Returns the work units resulting from the query. Work units can be
    # executed in any order and in parallel.
    def get_work_unit_results(input : GetWorkUnitResultsRequest, &__user_block : GetWorkUnitResultsResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/GetWorkUnitResults"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "GetWorkUnitResults", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKUNITRESULTS, throttling_error_codes: THROTTLING_ERRORS_GETWORKUNITRESULTS), endpoint_params: ::AWS::LakeFormation::Client::EndpointParams.new, static_endpoint_params: ::AWS::LakeFormation::Client::EndpointParams.new, host_prefix: "data-") do |__response|
        if __response.success?
          __user_block.call(GetWorkUnitResultsResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"    then raise AccessDeniedException.from_response(__response, __err_body)
          when "ExpiredException"         then raise ExpiredException.from_response(__response, __err_body)
          when "InternalServiceException" then raise InternalServiceException.from_response(__response, __err_body)
          when "InvalidInputException"    then raise InvalidInputException.from_response(__response, __err_body)
          when "ThrottledException"       then raise ThrottledException.from_response(__response, __err_body)
          else                                 raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_work_unit_results, ::AWS::LakeFormation::GetWorkUnitResultsRequest, ::AWS::LakeFormation::GetWorkUnitResultsResponse)

    def get_work_unit_results(input : GetWorkUnitResultsRequest) : GetWorkUnitResultsResponse
      input.validate! if @config.validate_input?
      path = "/GetWorkUnitResults"
      headers = input.make_headers
      body = input.to_json
      __captured : GetWorkUnitResultsResponse? = nil
      stream_exec("POST", path, "GetWorkUnitResults", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_GETWORKUNITRESULTS, throttling_error_codes: THROTTLING_ERRORS_GETWORKUNITRESULTS), endpoint_params: ::AWS::LakeFormation::Client::EndpointParams.new, static_endpoint_params: ::AWS::LakeFormation::Client::EndpointParams.new, host_prefix: "data-") do |__response|
        if __response.success?
          __resp = GetWorkUnitResultsResponse.from_streaming_response(__response)
          if __body = __resp.result_stream
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.result_stream = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"    then raise AccessDeniedException.from_response(__response, __err_body)
          when "ExpiredException"         then raise ExpiredException.from_response(__response, __err_body)
          when "InternalServiceException" then raise InternalServiceException.from_response(__response, __err_body)
          when "InvalidInputException"    then raise InvalidInputException.from_response(__response, __err_body)
          when "ThrottledException"       then raise ThrottledException.from_response(__response, __err_body)
          else                                 raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_work_unit_results, ::AWS::LakeFormation::GetWorkUnitResultsRequest, ::AWS::LakeFormation::GetWorkUnitResultsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_work_unit_results_request_parts(input : GetWorkUnitResultsRequest) : ::AWS::PreparedRequest(::AWS::LakeFormation::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/GetWorkUnitResults"
      ::AWS::PreparedRequest(::AWS::LakeFormation::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "GetWorkUnitResults",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::LakeFormation::Client::EndpointParams.new,
        host_prefix: "data-",
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Retrieves the work units generated by the `StartQueryPlanning`
    # operation.
    rest_operation get_work_units, "GetWorkUnits", ::AWS::LakeFormation::GetWorkUnitsRequest, ::AWS::LakeFormation::GetWorkUnitsResponse, "POST", "/GetWorkUnits",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ExpiredException, InternalServiceException, InvalidInputException, WorkUnitsNotReadyYetException],
      host_prefix: "query-"

    # Grants permissions to the principal to access metadata in the Data
    # Catalog and data organized in underlying data storage such as Amazon
    # S3.
    #
    # For information about permissions, see [Security and Access Control to
    # Metadata and
    # Data](https://docs.aws.amazon.com/lake-formation/latest/dg/security-data-access.html).
    rest_operation grant_permissions, "GrantPermissions", ::AWS::LakeFormation::GrantPermissionsRequest, ::AWS::LakeFormation::GrantPermissionsResponse, "POST", "/GrantPermissions",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InvalidInputException]

    # Lists all the data cell filters on a table.
    rest_operation list_data_cells_filter, "ListDataCellsFilter", ::AWS::LakeFormation::ListDataCellsFilterRequest, ::AWS::LakeFormation::ListDataCellsFilterResponse, "POST", "/ListDataCellsFilter",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieve the current list of resources and principals that are opt in
    # to enforce Lake Formation permissions.
    rest_operation list_lake_formation_opt_ins, "ListLakeFormationOptIns", ::AWS::LakeFormation::ListLakeFormationOptInsRequest, ::AWS::LakeFormation::ListLakeFormationOptInsResponse, "POST", "/ListLakeFormationOptIns",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the LF-Tag expressions in caller’s account filtered based on
    # caller's permissions. Data Lake and read only admins implicitly can
    # see all tag expressions in their account, else caller needs DESCRIBE
    # permissions on tag expression.
    rest_operation list_lf_tag_expressions, "ListLFTagExpressions", ::AWS::LakeFormation::ListLFTagExpressionsRequest, ::AWS::LakeFormation::ListLFTagExpressionsResponse, "POST", "/ListLFTagExpressions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists LF-tags that the requester has permission to view.
    rest_operation list_lf_tags, "ListLFTags", ::AWS::LakeFormation::ListLFTagsRequest, ::AWS::LakeFormation::ListLFTagsResponse, "POST", "/ListLFTags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a list of the principal permissions on the resource, filtered
    # by the permissions of the caller. For example, if you are granted an
    # ALTER permission, you are able to see only the principal permissions
    # for ALTER.
    #
    # This operation returns only those permissions that have been
    # explicitly granted. If both `Principal` and `Resource` parameters are
    # provided, the response returns effective permissions rather than the
    # explicitly granted permissions.
    #
    # For information about permissions, see [Security and Access Control to
    # Metadata and
    # Data](https://docs.aws.amazon.com/lake-formation/latest/dg/security-data-access.html).
    rest_operation list_permissions, "ListPermissions", ::AWS::LakeFormation::ListPermissionsRequest, ::AWS::LakeFormation::ListPermissionsResponse, "POST", "/ListPermissions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the resources registered to be managed by the Data Catalog.
    rest_operation list_resources, "ListResources", ::AWS::LakeFormation::ListResourcesRequest, ::AWS::LakeFormation::ListResourcesResponse, "POST", "/ListResources",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the row-level security policies in the Data Catalog.
    rest_operation list_rls_policies, "ListRLSPolicies", ::AWS::LakeFormation::ListRLSPoliciesRequest, ::AWS::LakeFormation::ListRLSPoliciesResponse, "POST", "/ListRLSPolicies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the row-level security policy attachments in the Data Catalog.
    # You can filter the results by resource, principal, or policy name.
    rest_operation list_rls_policy_attachments, "ListRLSPolicyAttachments", ::AWS::LakeFormation::ListRLSPolicyAttachmentsRequest, ::AWS::LakeFormation::ListRLSPolicyAttachmentsResponse, "POST", "/ListRLSPolicyAttachments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the configuration of all storage optimizers associated with a
    # specified table.
    rest_operation list_table_storage_optimizers, "ListTableStorageOptimizers", ::AWS::LakeFormation::ListTableStorageOptimizersRequest, ::AWS::LakeFormation::ListTableStorageOptimizersResponse, "POST", "/ListTableStorageOptimizers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Returns metadata about transactions and their status. To prevent the
    # response from growing indefinitely, only uncommitted transactions and
    # those available for time-travel queries are returned.
    #
    # This operation can help you identify uncommitted transactions or to
    # get information about transactions.
    rest_operation list_transactions, "ListTransactions", ::AWS::LakeFormation::ListTransactionsRequest, ::AWS::LakeFormation::ListTransactionsResponse, "POST", "/ListTransactions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Sets the list of data lake administrators who have admin privileges on
    # all resources managed by Lake Formation. For more information on admin
    # privileges, see [Granting Lake Formation
    # Permissions](https://docs.aws.amazon.com/lake-formation/latest/dg/lake-formation-permissions.html).
    #
    # This API replaces the current list of data lake admins with the new
    # list being passed. To add an admin, fetch the current list and add the
    # new admin to that list and pass that list in this API.
    rest_operation put_data_lake_settings, "PutDataLakeSettings", ::AWS::LakeFormation::PutDataLakeSettingsRequest, ::AWS::LakeFormation::PutDataLakeSettingsResponse, "POST", "/PutDataLakeSettings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidInputException]

    # Registers the resource as managed by the Data Catalog.
    #
    # To add or update data, Lake Formation needs read/write access to the
    # chosen data location. Choose a role that you know has permission to do
    # this, or choose the AWSServiceRoleForLakeFormationDataAccess
    # service-linked role. When you register the first Amazon S3 path, the
    # service-linked role and a new inline policy are created on your
    # behalf. Lake Formation adds the first path to the inline policy and
    # attaches it to the service-linked role. When you register subsequent
    # paths, Lake Formation adds the path to the existing policy.
    #
    # The following request registers a new location and gives Lake
    # Formation permission to use the service-linked role to access that
    # location.
    #
    # `ResourceArn = arn:aws:s3:::my-bucket/ UseServiceLinkedRole = true`
    #
    # If `UseServiceLinkedRole` is not set to true, you must provide or set
    # the `RoleArn`:
    #
    # `arn:aws:iam::12345:role/my-data-access-role`
    rest_operation register_resource, "RegisterResource", ::AWS::LakeFormation::RegisterResourceRequest, ::AWS::LakeFormation::RegisterResourceResponse, "POST", "/RegisterResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Removes an LF-tag from the resource. Only database, table, or
    # tableWithColumns resource are allowed. To tag columns, use the column
    # inclusion list in `tableWithColumns` to specify column input.
    rest_operation remove_lf_tags_from_resource, "RemoveLFTagsFromResource", ::AWS::LakeFormation::RemoveLFTagsFromResourceRequest, ::AWS::LakeFormation::RemoveLFTagsFromResourceResponse, "POST", "/RemoveLFTagsFromResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Revokes permissions to the principal to access metadata in the Data
    # Catalog and data organized in underlying data storage such as Amazon
    # S3.
    rest_operation revoke_permissions, "RevokePermissions", ::AWS::LakeFormation::RevokePermissionsRequest, ::AWS::LakeFormation::RevokePermissionsResponse, "POST", "/RevokePermissions",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InvalidInputException]

    # This operation allows a search on `DATABASE` resources by
    # `TagCondition`. This operation is used by admins who want to grant
    # user permissions on certain `TagConditions`. Before making a grant,
    # the admin can use `SearchDatabasesByTags` to find all resources where
    # the given `TagConditions` are valid to verify whether the returned
    # resources can be shared.
    rest_operation search_databases_by_lf_tags, "SearchDatabasesByLFTags", ::AWS::LakeFormation::SearchDatabasesByLFTagsRequest, ::AWS::LakeFormation::SearchDatabasesByLFTagsResponse, "POST", "/SearchDatabasesByLFTags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # This operation allows a search on `TABLE` resources by `LFTag`s. This
    # will be used by admins who want to grant user permissions on certain
    # LF-tags. Before making a grant, the admin can use
    # `SearchTablesByLFTags` to find all resources where the given `LFTag`s
    # are valid to verify whether the returned resources can be shared.
    rest_operation search_tables_by_lf_tags, "SearchTablesByLFTags", ::AWS::LakeFormation::SearchTablesByLFTagsRequest, ::AWS::LakeFormation::SearchTablesByLFTagsResponse, "POST", "/SearchTablesByLFTags",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Submits a request to process a query statement.
    #
    # This operation generates work units that can be retrieved with the
    # `GetWorkUnits` operation as soon as the query state is
    # WORKUNITS_AVAILABLE or FINISHED.
    rest_operation start_query_planning, "StartQueryPlanning", ::AWS::LakeFormation::StartQueryPlanningRequest, ::AWS::LakeFormation::StartQueryPlanningResponse, "POST", "/StartQueryPlanning",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottledException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUERYPLANNING, throttling_error_codes: THROTTLING_ERRORS_STARTQUERYPLANNING},
      host_prefix: "query-"

    # Starts a new transaction and returns its transaction ID. Transaction
    # IDs are opaque objects that you can use to identify a transaction.
    rest_operation start_transaction, "StartTransaction", ::AWS::LakeFormation::StartTransactionRequest, ::AWS::LakeFormation::StartTransactionResponse, "POST", "/StartTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, OperationTimeoutException]

    # Updates a data cell filter.
    rest_operation update_data_cells_filter, "UpdateDataCellsFilter", ::AWS::LakeFormation::UpdateDataCellsFilterRequest, ::AWS::LakeFormation::UpdateDataCellsFilterResponse, "POST", "/UpdateDataCellsFilter",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the IAM Identity Center connection parameters.
    rest_operation update_lake_formation_identity_center_configuration, "UpdateLakeFormationIdentityCenterConfiguration", ::AWS::LakeFormation::UpdateLakeFormationIdentityCenterConfigurationRequest, ::AWS::LakeFormation::UpdateLakeFormationIdentityCenterConfigurationResponse, "POST", "/UpdateLakeFormationIdentityCenterConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the list of possible values for the specified LF-tag key. If
    # the LF-tag does not exist, the operation throws an
    # EntityNotFoundException. The values in the delete key values will be
    # deleted from list of possible values. If any value in the delete key
    # values is attached to a resource, then API errors out with a 400
    # Exception - "Update not allowed". Untag the attribute before deleting
    # the LF-tag key's value.
    rest_operation update_lf_tag, "UpdateLFTag", ::AWS::LakeFormation::UpdateLFTagRequest, ::AWS::LakeFormation::UpdateLFTagResponse, "POST", "/UpdateLFTag",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the name of the LF-Tag expression to the new description and
    # expression body provided. Updating a LF-Tag expression immediately
    # changes the permission boundaries of all existing `LFTagPolicy`
    # permission grants that reference the given LF-Tag expression.
    rest_operation update_lf_tag_expression, "UpdateLFTagExpression", ::AWS::LakeFormation::UpdateLFTagExpressionRequest, ::AWS::LakeFormation::UpdateLFTagExpressionResponse, "POST", "/UpdateLFTagExpression",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Updates the data access role used for vending access to the given
    # (registered) resource in Lake Formation.
    rest_operation update_resource, "UpdateResource", ::AWS::LakeFormation::UpdateResourceRequest, ::AWS::LakeFormation::UpdateResourceResponse, "POST", "/UpdateResource",
      body: input.to_json, content_type: "application/json",
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the filter expression of an existing row-level security
    # policy. The change applies to all attachments of the policy.
    rest_operation update_rls_policy, "UpdateRLSPolicy", ::AWS::LakeFormation::UpdateRLSPolicyRequest, ::AWS::LakeFormation::UpdateRLSPolicyResponse, "POST", "/UpdateRLSPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Updates the manifest of Amazon S3 objects that make up the specified
    # governed table.
    rest_operation update_table_objects, "UpdateTableObjects", ::AWS::LakeFormation::UpdateTableObjectsRequest, ::AWS::LakeFormation::UpdateTableObjectsResponse, "POST", "/UpdateTableObjects",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException, TransactionCanceledException, TransactionCommitInProgressException, TransactionCommittedException]

    # Updates the configuration of the storage optimizers for a table.
    rest_operation update_table_storage_optimizer, "UpdateTableStorageOptimizer", ::AWS::LakeFormation::UpdateTableStorageOptimizerRequest, ::AWS::LakeFormation::UpdateTableStorageOptimizerResponse, "POST", "/UpdateTableStorageOptimizer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    def get_effective_permissions_for_path_pages(input : GetEffectivePermissionsForPathRequest) : ::Iterator(GetEffectivePermissionsForPathResponse)
      Paginators::GetEffectivePermissionsForPath.new(self, input)
    end

    define_kwargs_overload(:get_effective_permissions_for_path_pages, GetEffectivePermissionsForPathRequest, ::Iterator(GetEffectivePermissionsForPathResponse))

    def get_effective_permissions_for_path_each_item(input : GetEffectivePermissionsForPathRequest) : ::Iterator(PrincipalResourcePermissions)
      get_effective_permissions_for_path_pages(input).flat_map do |page|
        page.permissions || ::Array(PrincipalResourcePermissions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_effective_permissions_for_path_each_item, GetEffectivePermissionsForPathRequest, ::Iterator(PrincipalResourcePermissions))

    def get_table_objects_pages(input : GetTableObjectsRequest) : ::Iterator(GetTableObjectsResponse)
      Paginators::GetTableObjects.new(self, input)
    end

    define_kwargs_overload(:get_table_objects_pages, GetTableObjectsRequest, ::Iterator(GetTableObjectsResponse))

    def get_table_objects_each_item(input : GetTableObjectsRequest) : ::Iterator(PartitionObjects)
      get_table_objects_pages(input).flat_map do |page|
        page.objects || ::Array(PartitionObjects?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_table_objects_each_item, GetTableObjectsRequest, ::Iterator(PartitionObjects))

    def get_work_units_pages(input : GetWorkUnitsRequest) : ::Iterator(GetWorkUnitsResponse)
      Paginators::GetWorkUnits.new(self, input)
    end

    define_kwargs_overload(:get_work_units_pages, GetWorkUnitsRequest, ::Iterator(GetWorkUnitsResponse))

    def get_work_units_each_item(input : GetWorkUnitsRequest) : ::Iterator(WorkUnitRange)
      get_work_units_pages(input).flat_map do |page|
        page.work_unit_ranges || ::Array(WorkUnitRange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_work_units_each_item, GetWorkUnitsRequest, ::Iterator(WorkUnitRange))

    def list_data_cells_filter_pages(input : ListDataCellsFilterRequest) : ::Iterator(ListDataCellsFilterResponse)
      Paginators::ListDataCellsFilter.new(self, input)
    end

    define_kwargs_overload(:list_data_cells_filter_pages, ListDataCellsFilterRequest, ::Iterator(ListDataCellsFilterResponse))

    def list_data_cells_filter_each_item(input : ListDataCellsFilterRequest) : ::Iterator(DataCellsFilter)
      list_data_cells_filter_pages(input).flat_map do |page|
        page.data_cells_filters || ::Array(DataCellsFilter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_cells_filter_each_item, ListDataCellsFilterRequest, ::Iterator(DataCellsFilter))

    def list_lake_formation_opt_ins_pages(input : ListLakeFormationOptInsRequest) : ::Iterator(ListLakeFormationOptInsResponse)
      Paginators::ListLakeFormationOptIns.new(self, input)
    end

    define_kwargs_overload(:list_lake_formation_opt_ins_pages, ListLakeFormationOptInsRequest, ::Iterator(ListLakeFormationOptInsResponse))

    def list_lake_formation_opt_ins_each_item(input : ListLakeFormationOptInsRequest) : ::Iterator(LakeFormationOptInsInfo)
      list_lake_formation_opt_ins_pages(input).flat_map do |page|
        page.lake_formation_opt_ins_info_list || ::Array(LakeFormationOptInsInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lake_formation_opt_ins_each_item, ListLakeFormationOptInsRequest, ::Iterator(LakeFormationOptInsInfo))

    def list_lf_tag_expressions_pages(input : ListLFTagExpressionsRequest) : ::Iterator(ListLFTagExpressionsResponse)
      Paginators::ListLFTagExpressions.new(self, input)
    end

    define_kwargs_overload(:list_lf_tag_expressions_pages, ListLFTagExpressionsRequest, ::Iterator(ListLFTagExpressionsResponse))

    def list_lf_tag_expressions_each_item(input : ListLFTagExpressionsRequest) : ::Iterator(LFTagExpression)
      list_lf_tag_expressions_pages(input).flat_map do |page|
        page.lf_tag_expressions || ::Array(LFTagExpression?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lf_tag_expressions_each_item, ListLFTagExpressionsRequest, ::Iterator(LFTagExpression))

    def list_lf_tags_pages(input : ListLFTagsRequest) : ::Iterator(ListLFTagsResponse)
      Paginators::ListLFTags.new(self, input)
    end

    define_kwargs_overload(:list_lf_tags_pages, ListLFTagsRequest, ::Iterator(ListLFTagsResponse))

    def list_lf_tags_each_item(input : ListLFTagsRequest) : ::Iterator(LFTagPair)
      list_lf_tags_pages(input).flat_map do |page|
        page.lf_tags || ::Array(LFTagPair?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lf_tags_each_item, ListLFTagsRequest, ::Iterator(LFTagPair))

    def list_permissions_pages(input : ListPermissionsRequest) : ::Iterator(ListPermissionsResponse)
      Paginators::ListPermissions.new(self, input)
    end

    define_kwargs_overload(:list_permissions_pages, ListPermissionsRequest, ::Iterator(ListPermissionsResponse))

    def list_permissions_each_item(input : ListPermissionsRequest) : ::Iterator(PrincipalResourcePermissions)
      list_permissions_pages(input).flat_map do |page|
        page.principal_resource_permissions || ::Array(PrincipalResourcePermissions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permissions_each_item, ListPermissionsRequest, ::Iterator(PrincipalResourcePermissions))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(ResourceInfo)
      list_resources_pages(input).flat_map do |page|
        page.resource_info_list || ::Array(ResourceInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(ResourceInfo))

    def list_rls_policies_pages(input : ListRLSPoliciesRequest) : ::Iterator(ListRLSPoliciesResponse)
      Paginators::ListRLSPolicies.new(self, input)
    end

    define_kwargs_overload(:list_rls_policies_pages, ListRLSPoliciesRequest, ::Iterator(ListRLSPoliciesResponse))

    def list_rls_policies_each_item(input : ListRLSPoliciesRequest) : ::Iterator(RLSPolicy)
      list_rls_policies_pages(input).flat_map do |page|
        page.rls_policies || ::Array(RLSPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rls_policies_each_item, ListRLSPoliciesRequest, ::Iterator(RLSPolicy))

    def list_rls_policy_attachments_pages(input : ListRLSPolicyAttachmentsRequest) : ::Iterator(ListRLSPolicyAttachmentsResponse)
      Paginators::ListRLSPolicyAttachments.new(self, input)
    end

    define_kwargs_overload(:list_rls_policy_attachments_pages, ListRLSPolicyAttachmentsRequest, ::Iterator(ListRLSPolicyAttachmentsResponse))

    def list_rls_policy_attachments_each_item(input : ListRLSPolicyAttachmentsRequest) : ::Iterator(RLSPolicyAttachment)
      list_rls_policy_attachments_pages(input).flat_map do |page|
        page.rls_policy_attachments || ::Array(RLSPolicyAttachment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rls_policy_attachments_each_item, ListRLSPolicyAttachmentsRequest, ::Iterator(RLSPolicyAttachment))

    def list_table_storage_optimizers_pages(input : ListTableStorageOptimizersRequest) : ::Iterator(ListTableStorageOptimizersResponse)
      Paginators::ListTableStorageOptimizers.new(self, input)
    end

    define_kwargs_overload(:list_table_storage_optimizers_pages, ListTableStorageOptimizersRequest, ::Iterator(ListTableStorageOptimizersResponse))

    def list_table_storage_optimizers_each_item(input : ListTableStorageOptimizersRequest) : ::Iterator(StorageOptimizer)
      list_table_storage_optimizers_pages(input).flat_map do |page|
        page.storage_optimizer_list || ::Array(StorageOptimizer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_storage_optimizers_each_item, ListTableStorageOptimizersRequest, ::Iterator(StorageOptimizer))

    def list_transactions_pages(input : ListTransactionsRequest) : ::Iterator(ListTransactionsResponse)
      Paginators::ListTransactions.new(self, input)
    end

    define_kwargs_overload(:list_transactions_pages, ListTransactionsRequest, ::Iterator(ListTransactionsResponse))

    def list_transactions_each_item(input : ListTransactionsRequest) : ::Iterator(TransactionDescription)
      list_transactions_pages(input).flat_map do |page|
        page.transactions || ::Array(TransactionDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transactions_each_item, ListTransactionsRequest, ::Iterator(TransactionDescription))

    def search_databases_by_lf_tags_pages(input : SearchDatabasesByLFTagsRequest) : ::Iterator(SearchDatabasesByLFTagsResponse)
      Paginators::SearchDatabasesByLFTags.new(self, input)
    end

    define_kwargs_overload(:search_databases_by_lf_tags_pages, SearchDatabasesByLFTagsRequest, ::Iterator(SearchDatabasesByLFTagsResponse))

    def search_databases_by_lf_tags_each_item(input : SearchDatabasesByLFTagsRequest) : ::Iterator(TaggedDatabase)
      search_databases_by_lf_tags_pages(input).flat_map do |page|
        page.database_list || ::Array(TaggedDatabase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_databases_by_lf_tags_each_item, SearchDatabasesByLFTagsRequest, ::Iterator(TaggedDatabase))

    def search_tables_by_lf_tags_pages(input : SearchTablesByLFTagsRequest) : ::Iterator(SearchTablesByLFTagsResponse)
      Paginators::SearchTablesByLFTags.new(self, input)
    end

    define_kwargs_overload(:search_tables_by_lf_tags_pages, SearchTablesByLFTagsRequest, ::Iterator(SearchTablesByLFTagsResponse))

    def search_tables_by_lf_tags_each_item(input : SearchTablesByLFTagsRequest) : ::Iterator(TaggedTable)
      search_tables_by_lf_tags_pages(input).flat_map do |page|
        page.table_list || ::Array(TaggedTable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_tables_by_lf_tags_each_item, SearchTablesByLFTagsRequest, ::Iterator(TaggedTable))
    OPERATIONS = {
      {name: :add_lf_tags_to_resource, input: AddLFTagsToResourceRequest, output: AddLFTagsToResourceResponse, kind: :request},
      {name: :analyze_access, input: AnalyzeAccessRequest, output: AnalyzeAccessResponse, kind: :request},
      {name: :assume_decorated_role_with_saml, input: AssumeDecoratedRoleWithSAMLRequest, output: AssumeDecoratedRoleWithSAMLResponse, kind: :request},
      {name: :attach_rls_policy, input: AttachRLSPolicyRequest, output: AttachRLSPolicyResponse, kind: :request},
      {name: :batch_grant_permissions, input: BatchGrantPermissionsRequest, output: BatchGrantPermissionsResponse, kind: :request},
      {name: :batch_revoke_permissions, input: BatchRevokePermissionsRequest, output: BatchRevokePermissionsResponse, kind: :request},
      {name: :cancel_transaction, input: CancelTransactionRequest, output: CancelTransactionResponse, kind: :request},
      {name: :commit_transaction, input: CommitTransactionRequest, output: CommitTransactionResponse, kind: :request},
      {name: :create_data_cells_filter, input: CreateDataCellsFilterRequest, output: CreateDataCellsFilterResponse, kind: :request},
      {name: :create_lake_formation_identity_center_configuration, input: CreateLakeFormationIdentityCenterConfigurationRequest, output: CreateLakeFormationIdentityCenterConfigurationResponse, kind: :request},
      {name: :create_lake_formation_opt_in, input: CreateLakeFormationOptInRequest, output: CreateLakeFormationOptInResponse, kind: :request},
      {name: :create_lf_tag, input: CreateLFTagRequest, output: CreateLFTagResponse, kind: :request},
      {name: :create_lf_tag_expression, input: CreateLFTagExpressionRequest, output: CreateLFTagExpressionResponse, kind: :request},
      {name: :create_rls_policy, input: CreateRLSPolicyRequest, output: CreateRLSPolicyResponse, kind: :request},
      {name: :delete_data_cells_filter, input: DeleteDataCellsFilterRequest, output: DeleteDataCellsFilterResponse, kind: :request},
      {name: :delete_lake_formation_identity_center_configuration, input: DeleteLakeFormationIdentityCenterConfigurationRequest, output: DeleteLakeFormationIdentityCenterConfigurationResponse, kind: :request},
      {name: :delete_lake_formation_opt_in, input: DeleteLakeFormationOptInRequest, output: DeleteLakeFormationOptInResponse, kind: :request},
      {name: :delete_lf_tag, input: DeleteLFTagRequest, output: DeleteLFTagResponse, kind: :request},
      {name: :delete_lf_tag_expression, input: DeleteLFTagExpressionRequest, output: DeleteLFTagExpressionResponse, kind: :request},
      {name: :delete_objects_on_cancel, input: DeleteObjectsOnCancelRequest, output: DeleteObjectsOnCancelResponse, kind: :request},
      {name: :delete_rls_policy, input: DeleteRLSPolicyRequest, output: DeleteRLSPolicyResponse, kind: :request},
      {name: :deregister_resource, input: DeregisterResourceRequest, output: DeregisterResourceResponse, kind: :request},
      {name: :describe_lake_formation_identity_center_configuration, input: DescribeLakeFormationIdentityCenterConfigurationRequest, output: DescribeLakeFormationIdentityCenterConfigurationResponse, kind: :request},
      {name: :describe_resource, input: DescribeResourceRequest, output: DescribeResourceResponse, kind: :request},
      {name: :describe_transaction, input: DescribeTransactionRequest, output: DescribeTransactionResponse, kind: :request},
      {name: :detach_rls_policy, input: DetachRLSPolicyRequest, output: DetachRLSPolicyResponse, kind: :request},
      {name: :extend_transaction, input: ExtendTransactionRequest, output: ExtendTransactionResponse, kind: :request},
      {name: :get_data_cells_filter, input: GetDataCellsFilterRequest, output: GetDataCellsFilterResponse, kind: :request},
      {name: :get_data_lake_principal, input: GetDataLakePrincipalRequest, output: GetDataLakePrincipalResponse, kind: :request},
      {name: :get_data_lake_settings, input: GetDataLakeSettingsRequest, output: GetDataLakeSettingsResponse, kind: :request},
      {name: :get_effective_permissions_for_path, input: GetEffectivePermissionsForPathRequest, output: GetEffectivePermissionsForPathResponse, kind: :request},
      {name: :get_glue_function_session_context, input: GetGlueFunctionSessionContextRequest, output: GetGlueFunctionSessionContextResponse, kind: :request},
      {name: :get_lf_tag, input: GetLFTagRequest, output: GetLFTagResponse, kind: :request},
      {name: :get_lf_tag_expression, input: GetLFTagExpressionRequest, output: GetLFTagExpressionResponse, kind: :request},
      {name: :get_query_state, input: GetQueryStateRequest, output: GetQueryStateResponse, kind: :request},
      {name: :get_query_statistics, input: GetQueryStatisticsRequest, output: GetQueryStatisticsResponse, kind: :request},
      {name: :get_resource_lf_tags, input: GetResourceLFTagsRequest, output: GetResourceLFTagsResponse, kind: :request},
      {name: :get_rls_policy, input: GetRLSPolicyRequest, output: GetRLSPolicyResponse, kind: :request},
      {name: :get_table_objects, input: GetTableObjectsRequest, output: GetTableObjectsResponse, kind: :request},
      {name: :get_temporary_data_location_credentials, input: GetTemporaryDataLocationCredentialsRequest, output: GetTemporaryDataLocationCredentialsResponse, kind: :request},
      {name: :get_temporary_glue_function_credentials, input: GetTemporaryGlueFunctionCredentialsRequest, output: GetTemporaryGlueFunctionCredentialsResponse, kind: :request},
      {name: :get_temporary_glue_partition_credentials, input: GetTemporaryGluePartitionCredentialsRequest, output: GetTemporaryGluePartitionCredentialsResponse, kind: :request},
      {name: :get_temporary_glue_table_credentials, input: GetTemporaryGlueTableCredentialsRequest, output: GetTemporaryGlueTableCredentialsResponse, kind: :request},
      {name: :get_work_unit_results, input: GetWorkUnitResultsRequest, output: GetWorkUnitResultsResponse, kind: :streaming},
      {name: :get_work_units, input: GetWorkUnitsRequest, output: GetWorkUnitsResponse, kind: :request},
      {name: :grant_permissions, input: GrantPermissionsRequest, output: GrantPermissionsResponse, kind: :request},
      {name: :list_data_cells_filter, input: ListDataCellsFilterRequest, output: ListDataCellsFilterResponse, kind: :request},
      {name: :list_lake_formation_opt_ins, input: ListLakeFormationOptInsRequest, output: ListLakeFormationOptInsResponse, kind: :request},
      {name: :list_lf_tag_expressions, input: ListLFTagExpressionsRequest, output: ListLFTagExpressionsResponse, kind: :request},
      {name: :list_lf_tags, input: ListLFTagsRequest, output: ListLFTagsResponse, kind: :request},
      {name: :list_permissions, input: ListPermissionsRequest, output: ListPermissionsResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :list_rls_policies, input: ListRLSPoliciesRequest, output: ListRLSPoliciesResponse, kind: :request},
      {name: :list_rls_policy_attachments, input: ListRLSPolicyAttachmentsRequest, output: ListRLSPolicyAttachmentsResponse, kind: :request},
      {name: :list_table_storage_optimizers, input: ListTableStorageOptimizersRequest, output: ListTableStorageOptimizersResponse, kind: :request},
      {name: :list_transactions, input: ListTransactionsRequest, output: ListTransactionsResponse, kind: :request},
      {name: :put_data_lake_settings, input: PutDataLakeSettingsRequest, output: PutDataLakeSettingsResponse, kind: :request},
      {name: :register_resource, input: RegisterResourceRequest, output: RegisterResourceResponse, kind: :request},
      {name: :remove_lf_tags_from_resource, input: RemoveLFTagsFromResourceRequest, output: RemoveLFTagsFromResourceResponse, kind: :request},
      {name: :revoke_permissions, input: RevokePermissionsRequest, output: RevokePermissionsResponse, kind: :request},
      {name: :search_databases_by_lf_tags, input: SearchDatabasesByLFTagsRequest, output: SearchDatabasesByLFTagsResponse, kind: :request},
      {name: :search_tables_by_lf_tags, input: SearchTablesByLFTagsRequest, output: SearchTablesByLFTagsResponse, kind: :request},
      {name: :start_query_planning, input: StartQueryPlanningRequest, output: StartQueryPlanningResponse, kind: :request},
      {name: :start_transaction, input: StartTransactionRequest, output: StartTransactionResponse, kind: :request},
      {name: :update_data_cells_filter, input: UpdateDataCellsFilterRequest, output: UpdateDataCellsFilterResponse, kind: :request},
      {name: :update_lake_formation_identity_center_configuration, input: UpdateLakeFormationIdentityCenterConfigurationRequest, output: UpdateLakeFormationIdentityCenterConfigurationResponse, kind: :request},
      {name: :update_lf_tag, input: UpdateLFTagRequest, output: UpdateLFTagResponse, kind: :request},
      {name: :update_lf_tag_expression, input: UpdateLFTagExpressionRequest, output: UpdateLFTagExpressionResponse, kind: :request},
      {name: :update_resource, input: UpdateResourceRequest, output: UpdateResourceResponse, kind: :request},
      {name: :update_rls_policy, input: UpdateRLSPolicyRequest, output: UpdateRLSPolicyResponse, kind: :request},
      {name: :update_table_objects, input: UpdateTableObjectsRequest, output: UpdateTableObjectsResponse, kind: :request},
      {name: :update_table_storage_optimizer, input: UpdateTableStorageOptimizerRequest, output: UpdateTableStorageOptimizerResponse, kind: :request},
    }
  end
end
